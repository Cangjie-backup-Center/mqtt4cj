package mqtt.packet

from std import collection.*
from encoding import hex.*

public open class MqttPacket <: ToString {
    static let MQTT_VERSION_V3: UInt8 = 0x04
    static let MQTT_VERSION_V5: UInt8 = 0x05

    // 控制报文类型
    static let PACKET_TYPE_RESERVED: UInt8 = 0 //保留
    static let PACKET_TYPE_CONNECT: UInt8 = 1 //客户端请求连接服务端
    static let PACKET_TYPE_CONNACK: UInt8 = 2 //连接报文确认
    static let PACKET_TYPE_PUBLISH: UInt8 = 3 //发布消息
    static let PACKET_TYPE_PUBACK: UInt8 = 4 //QoS 1消息发布收到确认
    static let PACKET_TYPE_PUBREC: UInt8 = 5 //发布收到（保证交付第一步）
    static let PACKET_TYPE_PUBREL: UInt8 = 6 //发布释放（保证交付第二步）
    static let PACKET_TYPE_PUBCOMP: UInt8 = 7 //QoS 2消息发布完成（保证交互第三步）
    static let PACKET_TYPE_SUBSCRIBE: UInt8 = 8 //客户端订阅请求
    static let PACKET_TYPE_SUBACK: UInt8 = 9 //订阅请求报文确认
    static let PACKET_TYPE_UNSUBSCRIBE: UInt8 = 10 //客户端取消订阅请求
    static let PACKET_TYPE_UNSUBACK: UInt8 = 11 //取消订阅报文确认
    static let PACKET_TYPE_PINGREQ: UInt8 = 12 //心跳请求
    static let PACKET_TYPE_PINGRESP: UInt8 = 13 //心跳响应
    static let PACKET_TYPE_DISCONNECT: UInt8 = 14 //客户端断开连接
    static let PACKET_TYPE_AUTH: UInt8 = 15 //认证交换

    static let PACKET_RESERVED_MASKS: Array<UInt8> = [0, 0, 0, 0, 0, 0, 2, 0, 2, 0, 2, 0, 0, 0, 0, 0]

    var packetType: UInt8 = PACKET_TYPE_RESERVED
    var packetFlags: UInt8 = 0
    let varHeadBuf = ArrayList<UInt8>()
    let payloadBuf = ArrayList<UInt8>()

    var version = MqttVersion.V3

    public open func getVarHeadBuf(): ArrayList<UInt8> {
        return varHeadBuf
    }

    public open func getPayloadBuf(): ArrayList<UInt8> {
        return payloadBuf
    }

    public func getBuf(): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.addAll(getHeadBuf())
        buf.addAll(payloadBuf)
        return buf
    }

    public func getHeadBuf(): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        getVarHeadBuf()
        getPayloadBuf()
        buf.addAll(getFixedHeadBuf())
        buf.addAll(varHeadBuf)
        return buf
    }

    public open func getFixedHeadBuf(): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.add((packetType << 4) | packetFlags)
        buf.addAll(getRemainingLength())
        return buf
    }

    func getRemainingLength(): ArrayList<UInt8> {
        let length = varHeadBuf.size() + payloadBuf.size()
        return MqttDataUtils.getLengthBuf(length)
    }

    static public func parseMessage(
        firstByte: UInt8,
        remLen: Int64,
        buf: ArrayList<UInt8>,
        version!: MqttVersion = MqttVersion.V3
    ): MqttPacket {
        let packetType = firstByte >> 4
        let packetFlag = firstByte & 0x0f

        var message: MqttPacket = match (packetType) {
            case 1 => MqttConnect(buf, version: version) //PACKET_TYPE_CONNECT
            case 2 => MqttConnAck(buf, version: version) //PACKET_TYPE_CONNACK
            case 3 => MqttPublish(packetFlag, buf, version: version) //PACKET_TYPE_PUBLISH
            case 4 => MqttPubAck(buf, version: version) //PACKET_TYPE_PUBACK
            case 5 => MqttPubRec(buf, version: version) //PACKET_TYPE_PUBREC
            case 6 => MqttPubRel(buf, version: version) //PACKET_TYPE_PUBREL
            case 7 => MqttPubComp(buf, version: version) //PACKET_TYPE_PUBCOMP
            case 8 => MqttSubscribe(buf, version: version) //PACKET_TYPE_SUBSCRIBE
            case 9 => MqttSubAck(buf, version: version) //PACKET_TYPE_SUBACK
            case 10 => MqttUnsubscribe(buf, version: version) //PACKET_TYPE_UNSUBSCRIBE
            case 11 => MqttUnsubAck(buf, version: version) //PACKET_TYPE_UNSUBACK
            case 12 => MqttPingReq() //PACKET_TYPE_PINGREQ
            case 13 => MqttPingResp() //PACKET_TYPE_PINGRESP
            case 14 => MqttDisconnect(buf, version: version) //PACKET_TYPE_DISCONNECT
            case 15 => MqttAuth(buf, version: version) //PACKET_TYPE_AUTH
            case _ => MqttPacket()
        }
        return message
    }

    public open func toString(): String {
        return "MqttPacket []"
    }

    public open func printHex() {
        let headStr = toHexString(Array<UInt8>(getHeadBuf()))
        println("head hex: ${headStr}")
        let payloadStr = toHexString(Array<UInt8>(payloadBuf))
        println("payload hex: ${payloadStr}")
    }
}

public enum MqttVersion {
    V3 | V5

    public func value(): UInt8 {
        return match (this) {
            case V3 => MqttPacket.MQTT_VERSION_V3
            case V5 => MqttPacket.MQTT_VERSION_V5
        }
    }
}
