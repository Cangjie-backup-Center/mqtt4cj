package mqtt.packet

public class MqttSubscribeData <: ToString {
    var topic: String = ""
    var qos: UInt8 = 1
    var noLocal: Bool = false
    var retainAsPublished: Bool = false

    public init(topic: String, qos: UInt8) {
        this.topic = topic
        this.qos = qos
    }

    public func getBuf(): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.addAll(MqttDataUtils.int16ToByteBuf(Int16(topic.size())))
        buf.addAll(topic.toUtf8Array())
        var subscriptionOptions: UInt8 = qos
        if (noLocal) {
            subscriptionOptions |= 0x04
        }
        if (retainAsPublished) {
            subscriptionOptions |= 0x08
        }
        buf.add(subscriptionOptions)
        return buf
    }

    public func toString(): String{
        return "MqttSubscribe(topic=${topic}, qos=${qos})"
    }
}
