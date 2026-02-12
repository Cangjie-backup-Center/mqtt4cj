// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.io.*

@Test
public class Tester {
    @TestCase
    func t1(): Unit {
        let msg = MqttMessage("asd".toArray())
        msg.setQos(1)
        let mqttPublish = MqttPublish("mymsg", msg)
        mqttPublish.setMessageId(125)
        let mqttPubRec = MqttPubRec(mqttPublish)
        let mqttPubRel = MqttPubRel(mqttPubRec)

        mqttPubRel.setMessageId(125)
        mqttPubRel.setDuplicate(true)

        let str = #"PUBREL msgId 125"#
        @PowerAssert(mqttPubRel.toString() == str)
        @PowerAssert(mqttPubRel.isMessageIdRequired() == true)
        // @PowerAssert(mqttPubRel.getMessage().toString() == "asd")
        @PowerAssert(mqttPubRel.getKey() == "125")
        // @PowerAssert(mqttPubRel.getTopicName() == "mymsg")
        @PowerAssert(mqttPubRel.getType() == 6)

        // mqttPubRel.setToken()
        // @PowerAssert(mqttPubRel.getToken() == )

        @PowerAssert(mqttPubRel.getPayload() == [])
        @PowerAssert(mqttPubRel.getPayloadBytes() == [])
        @PowerAssert(mqttPubRel.getPayloadOffset() == 0)
        @PowerAssert(mqttPubRel.getPayloadLength() == 0)

        @PowerAssert(mqttPubRel.getHeader() == [106u8, 2, 0, 125])
        @PowerAssert(mqttPubRel.getHeaderBytes() == [106u8, 2, 0, 125])
        @PowerAssert(mqttPubRel.getHeaderOffset() == 0)
        @PowerAssert(mqttPubRel.getHeaderLength() == 4)
    }
    @TestCase
    func t2(): Unit {
        let msg = MqttMessage("asd".toArray())
        let mqttPubRel = MqttPubRel([0,33])

        mqttPubRel.setMessageId(125)
        mqttPubRel.setDuplicate(true)

        let str = #"PUBREL msgId 125"#
        @PowerAssert(mqttPubRel.toString() == str)
        @PowerAssert(mqttPubRel.isMessageIdRequired() == true)
        // @PowerAssert(mqttPubRel.getMessage().toString() == "asd")
        @PowerAssert(mqttPubRel.getKey() == "125")
        // @PowerAssert(mqttPubRel.getTopicName() == "mymsg")
        @PowerAssert(mqttPubRel.getType() == 6)

        // mqttPubRel.setToken()
        // @PowerAssert(mqttPubRel.getToken() == )

        @PowerAssert(mqttPubRel.getPayload() == [])
        @PowerAssert(mqttPubRel.getPayloadBytes() == [])
        @PowerAssert(mqttPubRel.getPayloadOffset() == 0)
        @PowerAssert(mqttPubRel.getPayloadLength() == 0)

        @PowerAssert(mqttPubRel.getHeader() == [106u8, 2, 0, 125])
        @PowerAssert(mqttPubRel.getHeaderBytes() == [106u8, 2, 0, 125])
        @PowerAssert(mqttPubRel.getHeaderOffset() == 0)
        @PowerAssert(mqttPubRel.getHeaderLength() == 4)
    }
}
