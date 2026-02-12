// EXEC: cjc %import-path %L %l %f
// EXEC: ./main --no-color --no-progress

public import cangjie_tpc::mqtt4cj.mqttv3.*
public import stdx.log.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*
public import stdx.encoding.hex.*
public import std.convert.*
public import stdx.encoding.base64.*

main(): Int64 {
    let test = decodeTest()
    test.test1()
    test.test2()
    test.test3()
    return 0
}

@Test
public class decodeTest {
    @TestCase
    public func test1(): Unit {
        //正常
        var flag = 0
        var arr = "测试buffer: ？？？ 测试Array<UInt8>其他"
        var stream = ByteBuffer()
        stream.write([0])
        stream.write(UInt8(arr.size))
        stream.write(arr.toArray())
        try {
            MqttWireMessage.decodeUTF8(stream)
        } catch (e: MqttException) {
            flag = 1
        }
        @Assert(flag, 0)
    }

    @TestCase
    public func test2(): Unit {
        //包含LowSurrogate字符
        var flag = 1
        var arr = "测试buffer: ？？？ 测试Array<UInt8>其他${'\u{0}'}"
        var stream = ByteBuffer()
        stream.write([0])
        stream.write(UInt8(arr.size))
        stream.write(arr.toArray())
        try {
            MqttWireMessage.decodeUTF8(stream)
        } catch (e: MqttException) {
            flag = 0
        }
        @Assert(flag, 0)
    }

    @TestCase
    public func test3(): Unit {
        var flag = 1
        try {
            MqttWireMessage.validateVariableByteInt(-1)
        } catch (e: IllegalArgumentException) {
            flag = 0
        }
        @Assert(flag, 0)
    }

    @TestCase
    public func test4(): Unit {
        //包含ISOControl字符
        var flag = 1
        var arr = "测试buffer: ？？？ ${Rune(17)}测试Array<UInt8>其他"
        var stream = ByteBuffer()
        stream.write([0])
        stream.write(UInt8(arr.size))
        stream.write(arr.toArray())
        try {
            MqttWireMessage.decodeUTF8(stream)
        } catch (e: MqttException) {
            flag = 0
        }
        @Assert(flag, 0)
    }
}
