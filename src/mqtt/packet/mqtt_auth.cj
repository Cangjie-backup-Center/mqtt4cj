package mqtt.packet

public class MqttAuth <: MqttPacket {
    let validReturnCodes: Array<UInt8> = [
        MqttReturnCode.RETURN_CODE_SUCCESS,
        MqttReturnCode.RETURN_CODE_CONTINUE_AUTHENTICATION,
        MqttReturnCode.RETURN_CODE_RE_AUTHENTICATE
    ]

    let validProperties: Array<UInt8> = [
        MqttProperties.AUTH_METHOD_IDENTIFIER,
        MqttProperties.AUTH_DATA_IDENTIFIER,
        MqttProperties.REASON_STRING_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    public var reasonCode: UInt8
    var propertie: MqttProperties

    public init(
        reasonCode!: UInt8 = MqttReturnCode.RETURN_CODE_SUCCESS,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_AUTH
        packetFlags = PACKET_RESERVED_MASKS[15]
        this.reasonCode = reasonCode
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(buf: ArrayList<UInt8>, version!: MqttVersion = MqttVersion.V3) {
        packetType = PACKET_TYPE_AUTH
        packetFlags = PACKET_RESERVED_MASKS[15]
        this.version = version
        reasonCode = MqttReturnCode.RETURN_CODE_SUCCESS
        propertie = MqttProperties(validProperties)
        if (version.value() == MQTT_VERSION_V5) {
            reasonCode = buf[0]
            buf.remove(0)
            propertie.parseProperties(buf)
        }
    }

    private func setVarHead() {
        varHeadBuf.clear()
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
        return "MqttAuth: [reasonCode=${reasonCode}]"
    }
}
