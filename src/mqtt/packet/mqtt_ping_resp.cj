package mqtt.packet

public class MqttPingResp <: MqttPacket {
    init() {
        packetType = PACKET_TYPE_PINGRESP
        packetFlags = PACKET_RESERVED_MASKS[13]
    }

    public override func toString(): String {
        return "MqttPingResp []"
    }
}