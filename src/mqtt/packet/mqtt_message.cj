package mqtt.packet

public class MqttMessage {
    public var qos: UInt8 = 1
    public var dup = false
    public var retained = false
    public var mutable = true
    public var messageId: Int64 = 0
    public var payload = ArrayList<UInt8>()
    public var properties = MqttProperties()

    public init(payload: ArrayList<UInt8>, qos: UInt8, retained: Bool) {
        this.payload = payload
        this.qos = qos
        this.retained = retained
    }
}
