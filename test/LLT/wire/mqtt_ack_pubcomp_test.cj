// EXEC: cjc %import-path %L %l %f
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*

main(): Int64 {
    let tester = Tester()
    tester.t1()
    tester.t2()
    tester.t3()
    tester.t4()
    0
}

@Test
public class Tester {
    @TestCase
    func t1(): Unit {
        let arr = ByteBuffer()
        arr.write(108u8, 111u8, 118u8, 101u8)
        let bytes = arr.bytes()
        @PowerAssert(bytes.toString() == "[108, 111, 118, 101]")

        let mqttAck = MqttPubComp(bytes)
        @PowerAssert(mqttAck.getMessageId() == 27759)
        @PowerAssert(mqttAck.getHeader() == [112u8, 2, 108, 111])
    }

    @TestCase
    func t2(): Unit {
        try {
            let mqttAck = MqttPubComp([])
        } catch (e: MqttException) {
            @PowerAssert(e.getMessage() == "MqttException")
            return
        }
        throw Exception()
    }

    @TestCase
    func t3(): Unit {
        let msg = MqttMessage("asd".toArray())
        let mqttPublish = MqttPublish("mymsg", msg)
        mqttPublish.setMessageId(125)

        let mqttAck = MqttPubComp(mqttPublish)
        @PowerAssert(mqttAck.getMessageId() == 125)
    }

    @TestCase
    func t4(): Unit {
        let mqttAck = MqttPubComp(125)
        @PowerAssert(mqttAck.getMessageId() == 125)
    }
}
