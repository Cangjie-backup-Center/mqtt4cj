package mqtt.packet

from std import collection.*

public class MqttConnect <: MqttPacket {
    public var clientId: String = ""
    public var userName: String = ""
    public var password: String = ""

    public var cleanStart = false
    public var willMessage: MqttMessage = MqttMessage(Array())
    public var keepAlive: UInt16 = 0

    let validProperties: Array<UInt8> = [
        MqttProperties.SESSION_EXPIRY_INTERVAL_IDENTIFIER,
        MqttProperties.WILL_DELAY_INTERVAL_IDENTIFIER,
        MqttProperties.RECEIVE_MAXIMUM_IDENTIFIER,
        MqttProperties.MAXIMUM_PACKET_SIZE_IDENTIFIER,
        MqttProperties.TOPIC_ALIAS_MAXIMUM_IDENTIFIER,
        MqttProperties.REQUEST_RESPONSE_INFO_IDENTIFIER,
        MqttProperties.REQUEST_PROBLEM_INFO_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER,
        MqttProperties.AUTH_METHOD_IDENTIFIER,
        MqttProperties.AUTH_DATA_IDENTIFIER
    ]

    var propertie = MqttProperties(validProperties)

    public init(
        clientId: String,
        keepAlive!: UInt16 = 60,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_CONNECT
        packetFlags = PACKET_RESERVED_MASKS[1]
        cleanStart = true
        this.keepAlive = keepAlive
        this.clientId = clientId
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(
        buf: ArrayList<UInt8>,
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_CONNECT
        packetFlags = PACKET_RESERVED_MASKS[1]
        this.version = version
    }

    private func setVarHead() {
        varHeadBuf.clear()
        setMqNmae()
        varHeadBuf.add(version.value())
        setFlag()
        varHeadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(keepAlive)))
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    private func setMqNmae() {
        let name = "MQTT"
        varHeadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(name.size())))
        varHeadBuf.addAll(name.toUtf8Array())
    }

    private func setFlag() {
        var connectFlags: UInt8 = 0
        if (cleanStart) {
            connectFlags |= 0x02
        }
        /* if (!willMessage.isEmpty()) {
            connectFlags |= 0x04
        } */
        if (!userName.isEmpty()) {
            connectFlags |= 0x80
        }
        if (!password.isEmpty()) {
            connectFlags |= 0x40
        }
        varHeadBuf.add(connectFlags)
    }

    private func setPayload() {
        payloadBuf.clear()
        payloadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(clientId.size())))
        payloadBuf.addAll(clientId.toUtf8Array())
        if (!userName.isEmpty()) {
            payloadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(userName.size())))
            payloadBuf.addAll(userName.toUtf8Array())
        }
        if (!password.isEmpty()) {
            payloadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(password.size())))
            payloadBuf.addAll(password.toUtf8Array())
        }
    }

    public override func getPayloadBuf(): ArrayList<UInt8> {
        setPayload()
        return payloadBuf
    }

    public override func toString(): String {
        return "MqttConnect [clientId=${clientId}, userName=${userName}, password=${password}]"
    }
}
