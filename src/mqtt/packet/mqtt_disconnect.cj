package mqtt.packet

public class MqttDisconnect <: MqttPacket {
    let validReturnCodes: Array<UInt8> = [
        MqttReturnCode.RETURN_CODE_SUCCESS,
        MqttReturnCode.RETURN_CODE_DISCONNECT_WITH_WILL_MESSAGE,
        MqttReturnCode.RETURN_CODE_UNSPECIFIED_ERROR,
        MqttReturnCode.RETURN_CODE_MALFORMED_CONTROL_PACKET,
        MqttReturnCode.RETURN_CODE_PROTOCOL_ERROR,
        MqttReturnCode.RETURN_CODE_IMPLEMENTATION_SPECIFIC_ERROR,
        MqttReturnCode.RETURN_CODE_NOT_AUTHORIZED,
        MqttReturnCode.RETURN_CODE_SERVER_BUSY,
        MqttReturnCode.RETURN_CODE_SERVER_SHUTTING_DOWN,
        MqttReturnCode.RETURN_CODE_KEEP_ALIVE_TIMEOUT,
        MqttReturnCode.RETURN_CODE_SESSION_TAKEN_OVER,
        MqttReturnCode.RETURN_CODE_TOPIC_FILTER_NOT_VALID,
        MqttReturnCode.RETURN_CODE_TOPIC_NAME_INVALID,
        MqttReturnCode.RETURN_CODE_RECEIVE_MAXIMUM_EXCEEDED,
        MqttReturnCode.RETURN_CODE_TOPIC_ALIAS_NOT_ACCEPTED,
        MqttReturnCode.RETURN_CODE_PACKET_TOO_LARGE,
        MqttReturnCode.RETURN_CODE_MESSAGE_RATE_TOO_HIGH,
        MqttReturnCode.RETURN_CODE_QUOTA_EXCEEDED,
        MqttReturnCode.RETURN_CODE_ADMINISTRITIVE_ACTION,
        MqttReturnCode.RETURN_CODE_PAYLOAD_FORMAT_INVALID,
        MqttReturnCode.RETURN_CODE_RETAIN_NOT_SUPPORTED,
        MqttReturnCode.RETURN_CODE_QOS_NOT_SUPPORTED,
        MqttReturnCode.RETURN_CODE_USE_ANOTHER_SERVER,
        MqttReturnCode.RETURN_CODE_SERVER_MOVED,
        MqttReturnCode.RETURN_CODE_SHARED_SUB_NOT_SUPPORTED,
        MqttReturnCode.RETURN_CODE_CONNECTION_RATE_EXCEEDED,
        MqttReturnCode.RETURN_CODE_MAXIMUM_CONNECT_TIME,
        MqttReturnCode.RETURN_CODE_SUB_IDENTIFIERS_NOT_SUPPORTED,
        MqttReturnCode.RETURN_CODE_WILDCARD_SUB_NOT_SUPPORTED
    ]

    let validProperties: Array<UInt8> = [
        MqttProperties.SESSION_EXPIRY_INTERVAL_IDENTIFIER,
        MqttProperties.SERVER_REFERENCE_IDENTIFIER,
        MqttProperties.REASON_STRING_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    var propertie = MqttProperties(validProperties)

    public var returnCode: UInt8

    public init(
        returnCode!: UInt8 = MqttReturnCode.RETURN_CODE_SUCCESS,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_DISCONNECT
        packetFlags = PACKET_RESERVED_MASKS[14]
        this.returnCode = returnCode
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(buf: ArrayList<UInt8>, version!: MqttVersion = MqttVersion.V3) {
        packetType = PACKET_TYPE_DISCONNECT
        packetFlags = PACKET_RESERVED_MASKS[14]
        this.version = version
        propertie = MqttProperties(validProperties)
        returnCode = buf[0]
        buf.remove(0)
        if (version.value() == MQTT_VERSION_V5) {
            propertie.parseProperties(buf)
        }
        payloadBuf.clear()
        payloadBuf.addAll(buf)
    }

    private func setVarHead() {
        varHeadBuf.clear()
        varHeadBuf.add(returnCode)
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    public override func toString(): String {
        return "MqttDisconnect [returnCode=${returnCode}]"
    }
}
