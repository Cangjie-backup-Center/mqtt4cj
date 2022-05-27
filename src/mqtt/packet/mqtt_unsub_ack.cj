package mqtt.packet

public class MqttUnsubAck <: MqttPacket {
    let validReturnCodes: Array<UInt8> = [
        MqttReturnCode.RETURN_CODE_SUCCESS,
        MqttReturnCode.RETURN_CODE_NO_SUBSCRIPTION_EXISTED,
        MqttReturnCode.RETURN_CODE_UNSPECIFIED_ERROR,
        MqttReturnCode.RETURN_CODE_IMPLEMENTATION_SPECIFIC_ERROR,
        MqttReturnCode.RETURN_CODE_NOT_AUTHORIZED,
        MqttReturnCode.RETURN_CODE_TOPIC_FILTER_NOT_VALID,
        MqttReturnCode.RETURN_CODE_PACKET_ID_IN_USE
    ]

    let validProperties: Array<UInt8> = [
        MqttProperties.REASON_STRING_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    var packetId: UInt16
    var propertie: MqttProperties

    public init(
        packetId!: UInt16 = 10,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_UNSUBACK
        packetFlags = PACKET_RESERVED_MASKS[11]
        this.packetId = packetId
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(buf: ArrayList<UInt8>, version!: MqttVersion = MqttVersion.V3) {
        packetType = PACKET_TYPE_UNSUBACK
        packetFlags = PACKET_RESERVED_MASKS[11]
        this.version = version
        propertie = MqttProperties(validProperties)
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
        return "MqttUnsubAck: [packetId=${packetId}, reasonCodes=${payloadBuf}]"
    }
}
