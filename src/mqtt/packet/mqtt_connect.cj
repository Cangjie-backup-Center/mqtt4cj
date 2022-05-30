package mqtt.packet

from std import collection.*

public class MqttConnect <: MqttPacket {
    public var clientId: String = ""
    public var userName: String = ""
    public var password: String = ""

    public var cleanStart = false
    public var keepAlive: Int16 = 0

    private var willMessage = MqSetData(MqttMessage(Array()))
    public var willDestination: String = ""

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

    let validWillProperties: Array<UInt8> = [
        MqttProperties.WILL_DELAY_INTERVAL_IDENTIFIER,
        MqttProperties.PAYLOAD_FORMAT_INDICATOR_IDENTIFIER,
        MqttProperties.MESSAGE_EXPIRY_INTERVAL_IDENTIFIER,
        MqttProperties.RESPONSE_TOPIC_IDENTIFIER,
        MqttProperties.CORRELATION_DATA_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER,
        MqttProperties.CONTENT_TYPE_IDENTIFIER
    ]

    var propertie: MqttProperties
    public var willProperties = MqttProperties(validWillProperties)

    public init(
        clientId: String,
        keepAlive!: Int16 = 60,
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

    init(buf: ArrayList<UInt8>) {
        packetType = PACKET_TYPE_CONNECT
        packetFlags = PACKET_RESERVED_MASKS[1]

        propertie = MqttProperties(validProperties)

        let mqName = MqttDataUtils.readUtf8(buf)
        let ver = MqttDataUtils.readByte(buf)
        this.version = match {
            case ver == MQTT_VERSION_V3 => MqttVersion.V3
            case _ => MqttVersion.V5
        }

        let connectFlags = MqttDataUtils.readByte(buf)
        this.cleanStart = (connectFlags & 0x02) != 0

        let willFlag = (connectFlags & 0x04) != 0
        if (willFlag) {
            willMessage.isSet = true
            willMessage.value.qos = (connectFlags >> 3) & 0x03
            willMessage.value.retained = (connectFlags & 0x20) != 0
        }
        let passwordFlag = (connectFlags & 0x40) != 0
        let usernameFlag = (connectFlags & 0x80) != 0

        this.keepAlive = MqttDataUtils.readInt16(buf)

        if (version.value() == MQTT_VERSION_V5) {
            propertie.parseProperties(buf)
        }

        this.clientId = MqttDataUtils.readUtf8(buf)

        if (willFlag) {
            if (version.value() == MQTT_VERSION_V5) {
                willProperties.parseProperties(buf)
            }
            this.willDestination = MqttDataUtils.readUtf8(buf)
            willMessage.value.payload = Array(MqttDataUtils.readByteArray(buf))
        }

        if (usernameFlag) {
            this.userName = MqttDataUtils.readUtf8(buf)
        }
        if (passwordFlag) {
            this.password = MqttDataUtils.readUtf8(buf)
        }
    }

    public func setWillMessage(willMessage: MqttMessage) {
        this.willMessage = MqSetData(true, willMessage)
    }

    public func getWillMessage(): MqttMessage {
        return willMessage.value
    }

    private func setVarHead() {
        varHeadBuf.clear()
        setMqNmae()
        varHeadBuf.add(version.value())
        setFlag()
        varHeadBuf.addAll(MqttDataUtils.int16ToByteBuf(keepAlive))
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

        if (willMessage.isSet) {
            connectFlags |= 0x04
            connectFlags |= (willMessage.value.qos << 3)
            if (willMessage.value.retained) {
                connectFlags |= 0x20
            }
        }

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
        if (willMessage.isSet) {
            if (version.value() == MQTT_VERSION_V5) {
                payloadBuf.addAll(willProperties.encodeProperties())
            }
            payloadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(willDestination.size())))
            payloadBuf.addAll(willDestination.toUtf8Array())
            payloadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(willMessage.value.payload.size())))
            payloadBuf.addAll(willMessage.value.payload)
        }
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
        return "MqttConnect [clientId=${clientId}, keepAlive=${keepAlive}, userName=${userName}, password=${password}]"
    }
}
