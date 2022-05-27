package mqtt.packet

public class MqttSubscribe <: MqttPacket {
    let validProperties: Array<UInt8> = [
        MqttProperties.SUBSCRIPTION_IDENTIFIER,
        MqttProperties.SUBSCRIPTION_IDENTIFIER_SINGLE,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    var propertie: MqttProperties
    public var packetId: UInt16
    var subscriptions: ArrayList<MqttSubscribeData>

    public init(
        subscriptions: ArrayList<MqttSubscribeData>,
        packetId!: UInt16 = 0,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_SUBSCRIBE
        packetFlags = PACKET_RESERVED_MASKS[8]
        this.subscriptions = subscriptions
        this.packetId = packetId
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(buf: ArrayList<UInt8>, version!: MqttVersion = MqttVersion.V3) {
        packetType = PACKET_TYPE_SUBSCRIBE
        packetFlags = PACKET_RESERVED_MASKS[8]
        this.version = version
        this.subscriptions = ArrayList<MqttSubscribeData>()
        propertie = MqttProperties(validProperties)
        packetId = MqttDataUtils.byteBufToUInt16(buf)
        for (i in 0..2) {
            buf.remove(0)
        }
        if (version.value() == MQTT_VERSION_V5) {
            propertie.parseProperties(buf)
        }
    }

    private func setVarHead() {
        varHeadBuf.clear()
        varHeadBuf.addAll(MqttDataUtils.uInt16ToByteBuf(packetId))
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    private func setPayload() {
        payloadBuf.clear()
        for(subscription in subscriptions){
            payloadBuf.addAll(subscription.getBuf())
        }
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    public override func getPayloadBuf(): ArrayList<UInt8> {
        setPayload()
        return payloadBuf
    }

    public override func toString(): String {
        return "MqttSubscribe: [packetId=${packetId}, subscriptions=${subscriptions}]"
    }
}
