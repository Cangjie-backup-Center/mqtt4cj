package packet

public class MqttSubscribe <: MqttMessage {
    let validProperties: Array<UInt8> = [
        MqttProperties.SUBSCRIPTION_IDENTIFIER,
        MqttProperties.SUBSCRIPTION_IDENTIFIER_SINGLE,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    var propertie = MqttProperties(validProperties)

    var packetId: UInt16 = 10
    var subscriptions = ArrayList<MqttSubscribeData>()

    public init() {
        packetType = PACKET_TYPE_SUBSCRIBE
        packetFlags = PACKET_RESERVED_MASKS[8]
    }

    public init(subscription: MqttSubscribeData, version: MqttVersion) {
        packetType = PACKET_TYPE_SUBSCRIBE
        packetFlags = PACKET_RESERVED_MASKS[8]
        subscriptions.clear()
        subscriptions.add(subscription)
        this.version = version
    }

    public init(subscription: MqttSubscribeData, propertie: MqttProperties, version: MqttVersion) {
        packetType = PACKET_TYPE_SUBSCRIBE
        packetFlags = PACKET_RESERVED_MASKS[8]
        subscriptions.clear()
        subscriptions.add(subscription)
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    /* init(subscriptions: ArrayList<MqttSubscribeData>, propertie: MqttProperties, version: MqttVersion) {
        packetType = PACKET_TYPE_SUBSCRIBE
        packetFlags = PACKET_RESERVED_MASKS[8]
        this.subscriptions = subscriptions
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    } */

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
        return "MqttSubscribe []"
    }
}
