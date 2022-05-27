package mqtt.packet

public class MqttSubAck <: MqttPacket {
    let validReturnCodes: Array<UInt8> = [
        MqttReturnCode.RETURN_CODE_MAX_QOS_0,
        MqttReturnCode.RETURN_CODE_MAX_QOS_1,
        MqttReturnCode.RETURN_CODE_MAX_QOS_2,
        MqttReturnCode.RETURN_CODE_UNSPECIFIED_ERROR,
        MqttReturnCode.RETURN_CODE_IMPLEMENTATION_SPECIFIC_ERROR,
        MqttReturnCode.RETURN_CODE_NOT_AUTHORIZED,
        MqttReturnCode.RETURN_CODE_TOPIC_FILTER_NOT_VALID,
        MqttReturnCode.RETURN_CODE_PACKET_ID_IN_USE,
        MqttReturnCode.RETURN_CODE_SHARED_SUB_NOT_SUPPORTED
    ]

    let validProperties: Array<UInt8> = [
        MqttProperties.REASON_STRING_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    var packetId: UInt16 = 0
    var propertie = MqttProperties(validProperties)

    public init() {
        packetType = PACKET_TYPE_SUBACK
        packetFlags = PACKET_RESERVED_MASKS[9]
    }

    public init(propertie: MqttProperties, version: MqttVersion) {
        packetType = PACKET_TYPE_SUBACK
        packetFlags = PACKET_RESERVED_MASKS[9]
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(buf: ArrayList<UInt8>, version!: MqttVersion = MqttVersion.V3) {
        packetType = PACKET_TYPE_SUBACK
        packetFlags = PACKET_RESERVED_MASKS[9]
        this.version = version
        packetId = MqttDataUtils.byteBufToUInt16(buf)
        for (i in 0..2) {
            buf.remove(0)
        }
        if (version.value() == MQTT_VERSION_V5) {
            propertie.parseProperties(buf)
        }
        payloadBuf.clear()
        payloadBuf.addAll(buf)
    }

    private func setVarHead() {
        varHeadBuf.clear()
        varHeadBuf.addAll(MqttDataUtils.uInt16ToByteBuf(packetId))
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    public override func toString(): String {
        return "MqttSubAck: [packetId=${packetId}, reasonCodes=${payloadBuf}]"
    }
}
