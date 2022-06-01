package mqtt.packet

public class MqttReturnCode {
    /** Success and general Return Codes **/
    public static let RETURN_CODE_SUCCESS: UInt8 = 0x00 // 0 成功
    public static let RETURN_CODE_MAX_QOS_0: UInt8 = 0x00 // 0
    public static let RETURN_CODE_MAX_QOS_1: UInt8 = 0x01 // 1
    public static let RETURN_CODE_MAX_QOS_2: UInt8 = 0x02 // 2
    public static let RETURN_CODE_DISCONNECT_WITH_WILL_MESSAGE: UInt8 = 0x04 // 4
    public static let RETURN_CODE_NO_MATCHING_SUBSCRIBERS: UInt8 = 0x10 // 16
    public static let RETURN_CODE_NO_SUBSCRIPTION_EXISTED: UInt8 = 0x11 // 17
    public static let RETURN_CODE_CONTINUE_AUTHENTICATION: UInt8 = 0x18 // 24
    public static let RETURN_CODE_RE_AUTHENTICATE: UInt8 = 0x19 // 25

    /** Error Return Codes **/
    public static let RETURN_CODE_UNSPECIFIED_ERROR: UInt8 = 0x80 // 128 未指明的错误
    public static let RETURN_CODE_MALFORMED_CONTROL_PACKET: UInt8 = 0x81 // 129 无效报文
    public static let RETURN_CODE_PROTOCOL_ERROR: UInt8 = 0x82 // 130 协议错误
    public static let RETURN_CODE_IMPLEMENTATION_SPECIFIC_ERROR: UInt8 = 0x83 // 131 实现特定错误
    public static let RETURN_CODE_UNSUPPORTED_PROTOCOL_VERSION: UInt8 = 0x84 // 132 协议版本不支持
    public static let RETURN_CODE_IDENTIFIER_NOT_VALID: UInt8 = 0x85 // 133 客户标识符无效
    public static let RETURN_CODE_BAD_USERNAME_OR_PASSWORD: UInt8 = 0x86 // 134 用户名密码错误
    public static let RETURN_CODE_NOT_AUTHORIZED: UInt8 = 0x87 // 135 未授权
    public static let RETURN_CODE_SERVER_UNAVAILABLE: UInt8 = 0x88 // 136 服务端不可用
    public static let RETURN_CODE_SERVER_BUSY: UInt8 = 0x89 // 137 服务端正忙
    public static let RETURN_CODE_BANNED: UInt8 = 0x8A // 138 禁止
    public static let RETURN_CODE_SERVER_SHUTTING_DOWN: UInt8 = 0x8B // 139 
    public static let RETURN_CODE_BAD_AUTHENTICATION: UInt8 = 0x8C // 140 无效的认证方法
    public static let RETURN_CODE_KEEP_ALIVE_TIMEOUT: UInt8 = 0x8D // 141 
    public static let RETURN_CODE_SESSION_TAKEN_OVER: UInt8 = 0x8E // 142
    public static let RETURN_CODE_TOPIC_FILTER_NOT_VALID: UInt8 = 0x8F // 143 
    public static let RETURN_CODE_TOPIC_NAME_INVALID: UInt8 = 0x90 // 144 主题名无效
    public static let RETURN_CODE_PACKET_ID_IN_USE: UInt8 = 0x91 // 145
    public static let RETURN_CODE_PACKET_ID_NOT_FOUND: UInt8 = 0x92 // 146
    public static let RETURN_CODE_RECEIVE_MAXIMUM_EXCEEDED: UInt8 = 0x93 // 147
    public static let RETURN_CODE_TOPIC_ALIAS_NOT_ACCEPTED: UInt8 = 0x94 // 148
    public static let RETURN_CODE_PACKET_TOO_LARGE: UInt8 = 0x95 // 149 报文过长
    public static let RETURN_CODE_MESSAGE_RATE_TOO_HIGH: UInt8 = 0x96 // 150
    public static let RETURN_CODE_QUOTA_EXCEEDED: UInt8 = 0x97 // 151 超出配额
    public static let RETURN_CODE_ADMINISTRITIVE_ACTION: UInt8 = 0x98 // 152
    public static let RETURN_CODE_PAYLOAD_FORMAT_INVALID: UInt8 = 0x99 // 153 载荷格式无效
    public static let RETURN_CODE_RETAIN_NOT_SUPPORTED: UInt8 = 0x9A // 154 不支持保留
    public static let RETURN_CODE_QOS_NOT_SUPPORTED: UInt8 = 0x9B // 155 不支持的 QoS 等级
    public static let RETURN_CODE_USE_ANOTHER_SERVER: UInt8 = 0x9C // 156 （临时）使用其他服务端
    public static let RETURN_CODE_SERVER_MOVED: UInt8 = 0x9D // 157 服务端已（永久）移动
    public static let RETURN_CODE_SHARED_SUB_NOT_SUPPORTED: UInt8 = 0x9E // 158
    public static let RETURN_CODE_CONNECTION_RATE_EXCEEDED: UInt8 = 0x9F // 159 超出连接速率限制
    public static let RETURN_CODE_MAXIMUM_CONNECT_TIME: UInt8 = 0xA0 // 160
    public static let RETURN_CODE_SUB_IDENTIFIERS_NOT_SUPPORTED: UInt8 = 0xA1 // 161
    public static let RETURN_CODE_WILDCARD_SUB_NOT_SUPPORTED: UInt8 = 0xA2 // 162
}
