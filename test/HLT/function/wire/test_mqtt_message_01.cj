// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.io.*

@Test
public class Tester {
    @TestCase
    func t1(): Unit {
        let msg = MqttReceivedMessage()
        msg.setMessageId(65)
        @PowerAssert(msg.getMessageId() == 65)
        msg.setDuplicate(false)
        @PowerAssert(msg.isDuplicate() == false)
        msg.setPayload([192, 168, 0, 1])
        // @PowerAssert(msg.getPayload() == [192u8, 168, 0, 1])
        let bytes: Array<UInt8> = msg.getPayload()
        @PowerAssert(bytes == [192u8, 168, 0, 1])
        msg.clearPayload()
        @PowerAssert(msg.getPayload() == [])
        msg.setId(56)
        @PowerAssert(msg.getMessageId() == 56)
    }
    @TestCase
    func t2(): Unit {
        var expect = try {
            MqttMessage.validateQos(-1)
            false
        } catch (e: IllegalArgumentException) {
            true
        }
        @PowerAssert(expect)
        expect = try {
            MqttMessage.validateQos(3)
            false
        } catch (e: IllegalArgumentException) {
            true
        }
        @PowerAssert(expect)

        // let msg = MqttMsg()
        // msg.setMutable(false)
        // expect = try {
        //     msg.setDuplicate(false)
        //     false
        // } catch (e: IllegalStateException) {
        //     true
        // }
        // @PowerAssert(expect)
        // expect = try {
        //     msg.setPayload([])
        //     false
        // } catch (e: IllegalStateException) {
        //     true
        // }
        // @PowerAssert(expect)
        // expect = try {
        //     msg.clearPayload()
        //     false
        // } catch (e: IllegalStateException) {
        //     true
        // }
        // @PowerAssert(expect)
        // expect = try {
        //     msg.setRetained(false)
        //     false
        // } catch (e: IllegalStateException) {
        //     true
        // }
        // @PowerAssert(expect)
        // expect = try {
        //     msg.setQos(1)
        //     false
        // } catch (e: IllegalStateException) {
        //     true
        // }
        // @PowerAssert(expect)
    }
}
// class MqttMsg <: MqttMessage {
//     func setMutable(b: Bool): Unit {
//         super.setMutable(b)
//     }
// }
