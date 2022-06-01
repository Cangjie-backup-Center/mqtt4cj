package mqtt.packet

from std import collection.*

public class MqttConnAck <: MqttPacket {
    public var sessionPresentFlags: Bool = false
    public var reasonCode: UInt8 = 0

    let validReturnCodes: Array<UInt8> = [
        MqttReturnCode.RETURN_CODE_SUCCESS,
        MqttReturnCode.RETURN_CODE_UNSPECIFIED_ERROR,
        MqttReturnCode.RETURN_CODE_MALFORMED_CONTROL_PACKET,
        MqttReturnCode.RETURN_CODE_PROTOCOL_ERROR,
        MqttReturnCode.RETURN_CODE_IMPLEMENTATION_SPECIFIC_ERROR,
        MqttReturnCode.RETURN_CODE_UNSUPPORTED_PROTOCOL_VERSION,
        MqttReturnCode.RETURN_CODE_IDENTIFIER_NOT_VALID,
        MqttReturnCode.RETURN_CODE_BAD_USERNAME_OR_PASSWORD,
        MqttReturnCode.RETURN_CODE_NOT_AUTHORIZED,
        MqttReturnCode.RETURN_CODE_SERVER_UNAVAILABLE,
        MqttReturnCode.RETURN_CODE_SERVER_BUSY,
        MqttReturnCode.RETURN_CODE_BANNED,
        MqttReturnCode.RETURN_CODE_BAD_AUTHENTICATION,
        MqttReturnCode.RETURN_CODE_TOPIC_NAME_INVALID,
        MqttReturnCode.RETURN_CODE_PACKET_TOO_LARGE,
        MqttReturnCode.RETURN_CODE_QUOTA_EXCEEDED,
        MqttReturnCode.RETURN_CODE_RETAIN_NOT_SUPPORTED,
        MqttReturnCode.RETURN_CODE_USE_ANOTHER_SERVER,
        MqttReturnCode.RETURN_CODE_SERVER_MOVED,
        MqttReturnCode.RETURN_CODE_CONNECTION_RATE_EXCEEDED
    ]

    let validProperties: Array<UInt8> = [
        MqttProperties.SESSION_EXPIRY_INTERVAL_IDENTIFIER,
        MqttProperties.RECEIVE_MAXIMUM_IDENTIFIER,
        MqttProperties.MAXIMUM_QOS_IDENTIFIER,
        MqttProperties.RETAIN_AVAILABLE_IDENTIFIER,
        MqttProperties.MAXIMUM_PACKET_SIZE_IDENTIFIER,
        MqttProperties.ASSIGNED_CLIENT_IDENTIFIER_IDENTIFIER,
        MqttProperties.TOPIC_ALIAS_MAXIMUM_IDENTIFIER,
        MqttProperties.WILDCARD_SUB_AVAILABLE_IDENTIFIER,
        MqttProperties.SUBSCRIPTION_AVAILABLE_IDENTIFIER,
        MqttProperties.SHARED_SUBSCRIPTION_AVAILABLE_IDENTIFIER,
        MqttProperties.SERVER_KEEP_ALIVE_IDENTIFIER,
        MqttProperties.RESPONSE_INFO_IDENTIFIER,
        MqttProperties.SERVER_REFERENCE_IDENTIFIER,
        MqttProperties.AUTH_METHOD_IDENTIFIER,
        MqttProperties.AUTH_DATA_IDENTIFIER,
        MqttProperties.REASON_STRING_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER
    ]

    var propertie: MqttProperties

    public init(
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_CONNACK
        packetFlags = PACKET_RESERVED_MASKS[2]
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version
    }

    init(
        buf: ArrayList<UInt8>,
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_CONNACK
        packetFlags = PACKET_RESERVED_MASKS[2]
        this.version = version
        propertie = MqttProperties(validProperties)
        sessionPresentFlags = (buf[0] & 0x01) == 0x01
        reasonCode = buf[1]
        if (version.value() == MQTT_VERSION_V5) {
            propertie.parseProperties(buf)
        }
    }

    private func setVarHead() {
        varHeadBuf.clear()
        setFlag()
        varHeadBuf.add(reasonCode)
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    private func setFlag() {
        var AckNowledgeFlags: UInt8 = 0
        if (sessionPresentFlags) {
            AckNowledgeFlags |= 0x01
        }
        varHeadBuf.add(AckNowledgeFlags)
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    public override func getPayloadBuf(): ArrayList<UInt8> {
        return payloadBuf
    }

    public override func toString(): String {
        return "MqttConnAck [returnCode=${reasonCode}, sessionPresent=${sessionPresentFlags}]"
    }
}
