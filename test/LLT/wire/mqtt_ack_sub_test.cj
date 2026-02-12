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

        let mqttAck = MqttSuback(bytes)
        @PowerAssert(mqttAck.toString() == "SUBACK msgId 27759 granted Qos 118 101")
        @PowerAssert(mqttAck.getMessageId() == 27759)
        @PowerAssert(mqttAck.getGrantedQos().toString() == "[118, 101]")
        @PowerAssert(mqttAck.getHeader() == [144u8, 0])
    }

    @TestCase
    func t2(): Unit {
        try {
            let mqttAck = MqttSuback([])
        } catch (e: MqttException) {
            @PowerAssert(e.getMessage() == "MqttException")
            return
        }
        throw Exception()
    }
    
    @TestCase
    func t3(): Unit {
        let arr = ByteBuffer()
        arr.write(108u8, 111u8)
        let bytes = arr.bytes()
        @PowerAssert(bytes.toString() == "[108, 111]")

        let mqttAck = MqttSuback(bytes)
        @PowerAssert(mqttAck.toString() == "SUBACK msgId 27759 granted Qos")
        @PowerAssert(mqttAck.getMessageId() == 27759)
        @PowerAssert(mqttAck.getGrantedQos().toString() == "[]")
    }
}
