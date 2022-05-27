package mqtt.packet

public class MqttPubAck <: MqttPacket {
    let validReturnCodes: Array<UInt8> = [
        MqttReturnCode.RETURN_CODE_SUCCESS,
        MqttReturnCode.RETURN_CODE_NO_MATCHING_SUBSCRIBERS,
        MqttReturnCode.RETURN_CODE_UNSPECIFIED_ERROR,
        MqttReturnCode.RETURN_CODE_IMPLEMENTATION_SPECIFIC_ERROR,
        MqttReturnCode.RETURN_CODE_NOT_AUTHORIZED,
        MqttReturnCode.RETURN_CODE_TOPIC_FILTER_NOT_VALID,
        MqttReturnCode.RETURN_CODE_PACKET_ID_IN_USE,
        MqttReturnCode.RETURN_CODE_QUOTA_EXCEEDED,
        MqttReturnCode.RETURN_CODE_PAYLOAD_FORMAT_INVALID
    ]

    let validProperties: Array<UInt8> = [
        MqttProperties.REASON_STRING_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    public var packetId: UInt16
    public var reasonCode: UInt8
    var propertie: MqttProperties

    public init(
        packetId!: UInt16 = 0,
        reasonCode!: UInt8 = MqttReturnCode.RETURN_CODE_SUCCESS,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_PUBACK
        packetFlags = PACKET_RESERVED_MASKS[4]
        this.packetId = packetId
        this.reasonCode = reasonCode
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(buf: ArrayList<UInt8>, version!: MqttVersion = MqttVersion.V3) {
        packetType = PACKET_TYPE_PUBACK
        packetFlags = PACKET_RESERVED_MASKS[4]
        this.version = version
        reasonCode = MqttReturnCode.RETURN_CODE_SUCCESS
        propertie = MqttProperties(validProperties)
        packetId = MqttDataUtils.byteBufToUInt16(buf)
        for (i in 0..2) {
            buf.remove(0)
        }
        if (version.value() == MQTT_VERSION_V5) {
            reasonCode = buf[0]
            buf.remove(0)
            propertie.parseProperties(buf)
        }
        payloadBuf.clear()
        payloadBuf.addAll(buf)
    }

    private func setVarHead() {
        varHeadBuf.clear()
        varHeadBuf.addAll(MqttDataUtils.uInt16ToByteBuf(packetId))
        varHeadBuf.add(reasonCode)
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    public override func toString(): String {
        return "MqttPubAck: [packetId=${packetId}, reasonCode=${reasonCode}]"
    }
}
