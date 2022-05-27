package mqtt.packet

public class MqttPublish <: MqttPacket {
    let validProperties: Array<UInt8> = [
        MqttProperties.PAYLOAD_FORMAT_INDICATOR_IDENTIFIER,
        MqttProperties.MESSAGE_EXPIRY_INTERVAL_IDENTIFIER,
        MqttProperties.TOPIC_ALIAS_IDENTIFIER,
        MqttProperties.RESPONSE_TOPIC_IDENTIFIER,
        MqttProperties.CORRELATION_DATA_IDENTIFIER,
        MqttProperties.USER_DEFINED_PAIR_IDENTIFIER,
        MqttProperties.CONTENT_TYPE_IDENTIFIER,
        MqttProperties.SUBSCRIPTION_IDENTIFIER_MULTI,
        MqttProperties.SUBSCRIPTION_IDENTIFIER
    ]

    var propertie: MqttProperties

    public var packetId: UInt16
    public var qos: UInt8 = 1
    public var dup = false
    public var retained = false
    public var topic: String = ""

    public init(
        topic: String,
        msg: MqttMessage,
        packetId!: UInt16 = 0,
        propertie!: MqttProperties = MqttProperties(),
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_PUBLISH

        this.topic = topic
        this.packetId = packetId
        this.propertie = propertie
        this.propertie.setValidProperties(validProperties)
        this.version = version

        this.qos = msg.qos
        this.dup = msg.dup
        this.retained = msg.retained
        payloadBuf.clear()
        payloadBuf.addAll(msg.payload)
        setPacketFlags()
    }

    init(
        packetFlags: UInt8,
        buf: ArrayList<UInt8>,
        version!: MqttVersion = MqttVersion.V3
    ) {
        packetType = PACKET_TYPE_CONNACK
        propertie = MqttProperties(validProperties)
        this.version = version
        this.packetFlags = packetFlags
        packetId = 0
        qos = (packetFlags >> 1) & 0x03
        if ((packetFlags & 0x01) == 0x01) {
            retained = true
        }
        if ((packetFlags & 0x08) == 0x08) {
            dup = true
        }
        topic = MqttDataUtils.readUtf8(buf)
        if (qos > 0) {
            packetId = MqttDataUtils.byteBufToUInt16(buf)
            for (i in 0..2) {
                buf.remove(0)
            }
        }
        if (version.value() == MQTT_VERSION_V5) {
            propertie.parseProperties(buf)
        }
        payloadBuf.clear()
        payloadBuf.addAll(buf)
    }

    private func setPacketFlags() {
        packetFlags = qos << 1
        if (retained) {
            packetFlags |= 0x01
        }
        if (dup) {
            packetFlags |= 0x08
        }
    }

    private func setVarHead() {
        varHeadBuf.clear()
        varHeadBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(topic.size())))
        varHeadBuf.addAll(topic.toUtf8Array())
        if (qos > 0) {
            varHeadBuf.addAll(MqttDataUtils.uInt16ToByteBuf(packetId))
        }
        if (version.value() == MQTT_VERSION_V5) {
            varHeadBuf.addAll(propertie.encodeProperties())
        }
    }

    public override func getVarHeadBuf(): ArrayList<UInt8> {
        setVarHead()
        return varHeadBuf
    }

    public override func toString(): String {
        return "MqttPublish [packetId=${packetId}, topic=${topic}, qos=${qos}, dup=${dup}, " +
            "retained=${retained}, payload=${String.fromUtf8(Array(payloadBuf))}]"
    }
}
