package mqtt.packet

public class MqttMessage {
    public var qos: UInt8
    public var dup = false
    public var retained: Bool
    public var mutable = true
    public var messageId: Int64 = 0
    public var payload = Array<UInt8>()
    public var properties = MqttProperties()

    public init(payload: Array<UInt8>, qos!: UInt8 = 1, retained!: Bool = false) {
        this.payload = payload
        this.qos = qos
        this.retained = retained
    }
}
