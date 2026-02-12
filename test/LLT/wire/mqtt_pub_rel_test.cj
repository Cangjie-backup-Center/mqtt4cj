// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*

/*
main(): Int64 {
    let tester = Tester()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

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
