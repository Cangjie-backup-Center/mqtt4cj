package mqtt.packet

public class MqttPingReq <: MqttPacket {
    public init() {
        packetType = PACKET_TYPE_PINGREQ
        packetFlags = PACKET_RESERVED_MASKS[12]
    }

    public override func toString(): String {
        return "MqttPingReq []"
    }
}