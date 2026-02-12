// EXEC: cjc %import-path %L %l %f
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*
public import std.time.*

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
        let aStream = ByteBuffer()
        let aArrays = [
            0u8,
            4u8,
            108u8,
            111u8,
            118u8,
            101u8,
            108u8,
            111u8,
            118u8,
            101u8,
            0u8,
            4u8,
            108u8,
            111u8,
            118u8,
            101u8
        ]
        aStream.write(aArrays)
        let sArray = aStream.bytes()
        @PowerAssert(sArray.toString() == aArrays.toString())
        let mqttConnect = MqttConnect(sArray)
        @PowerAssert(mqttConnect.toString() == "CONNECT clientId love keepAliveInterval 30309")
        @PowerAssert(mqttConnect.isCleanSession() == false)
        @PowerAssert(mqttConnect.getPayload() == [0u8, 4u8, 108u8, 111u8, 118u8, 101u8])
        @PowerAssert(mqttConnect.isMessageIdRequired() == false)
        @PowerAssert(mqttConnect.getKey() == "Con")
        @PowerAssert(mqttConnect.getHeader().toString() == "[16, 10, 0, 0, 118, 101]")
    }

    @TestCase
    func t2(): Unit {
        let RuneArray: Option<Array<Rune>> = [r'a', r'b', r'c', r'1', r'2', r'3']
        let mqttConnect = MqttConnect("love", 0, true, Duration.second * 30309, "zyf", RuneArray, MqttMessage(), "love")
        @Assert(mqttConnect.toString(), "CONNECT clientId love keepAliveInterval 30309")
        @Assert(mqttConnect.isCleanSession(), true)
        @Assert(mqttConnect.getPayload().toString(), "[0, 4, 108, 111, 118, 101, 0, 4, 108, 111, 118, 101, 0, 0, 0, 3, 122, 121, 102, 0, 6, 97, 98, 99, 49, 50, 51]")
        @Assert(mqttConnect.getHeader().toString(), "[16, 31, 0, 206, 118, 101]")
    }

    @TestCase
    func t3(): Unit {
        let RuneArray: Option<Array<Rune>> = [r'a', r'b', r'c', r'1', r'2', r'3']
        let mqttConnect = MqttConnect("love", 3, true, Duration.second * 30309, "zyf", RuneArray, MqttMessage(), "love")
        @Assert(mqttConnect.getHeader().toString(), "[16, 39, 0, 6, 77, 81, 73, 115, 100, 112, 3, 206, 118, 101]")
    }

    @TestCase
    func t4(): Unit {
        let RuneArray: Option<Array<Rune>> = [r'a', r'b', r'c', r'1', r'2', r'3']
        let mqttConnect = MqttConnect("love", 4, true, Duration.second * 30309, "zyf", RuneArray, MqttMessage(), "love")
        @Assert(mqttConnect.getHeader().toString(), "[16, 37, 0, 4, 77, 81, 84, 84, 4, 206, 118, 101]")
    }
}
