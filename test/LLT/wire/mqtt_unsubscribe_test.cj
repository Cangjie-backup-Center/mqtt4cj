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
        let arr = ByteBuffer()
        arr.write(0, 156)
        arr.write(0, 3)
        arr.write("asd".toArray())
        let bytes = arr.bytes()
        println(bytes.size)
        let msg = MqttUnsubscribe(bytes)
        let str = #"UNSUBSCRIBE names:["asd"]"#
        @PowerAssert(msg.toString() == str)
        @Assert(msg.getPayload(), bytes[2..])
    }
    @TestCase
    func t2(): Unit {
        let arr = ByteBuffer()
        let msg = MqttUnsubscribe(["asd"])
        let str = #"UNSUBSCRIBE names:["asd"]"#
        @PowerAssert(msg.toString() == str)
        @PowerAssert(msg.getPayload() == [0u8, 3, 97, 115, 100])
    }
    @TestCase
    func t3(): Unit {
        let arr = ByteBuffer()
        let msg = MqttUnsubscribe(["asd"])
        let str = #"UNSUBSCRIBE names:["asd"]"#
        @PowerAssert(msg.toString() == str)
        @PowerAssert(msg.isMessageIdRequired() == true)
        @PowerAssert(msg.getKey() == "0")
        @PowerAssert(msg.getType() == 10)

        // msg.setToken()
        // @PowerAssert(msg.getToken() == )

        @PowerAssert(msg.getPayload() == [0u8, 3, 97, 115, 100])

        @PowerAssert(msg.getHeader() == [162u8, 7, 0, 0])
    }
}
