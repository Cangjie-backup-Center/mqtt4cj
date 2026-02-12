// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import stdx.log.*
public import std.io.*
public import stdx.encoding.hex.*
public import std.convert.*
public import stdx.encoding.base64.*

@Test
public class dataTest {
    @TestCase
    public func logTest1(): Unit {
        let data = [10u8, 20u8]
        let uint8Array = data.slice(0, 2)
        var msgId = Int64.parse("0x" + toHexString(uint8Array))
        @Assert(msgId, 2580)
    }

    @TestCase
    public func logTest2(): Unit {
        var array: Array<UInt8> = [10, 20]
        let input = ByteBuffer()

        input.write(array)

        @Assert(input.length, 2)
        @Assert(input.remainLength, 2)
        // print(input.capacity)
        let shortArray: Array<UInt8> = [0u8, 0u8]

        input.read(shortArray[..1])
        @Assert(input.length, 2)
        @Assert(input.remainLength, 1)
        let otr = input.read(shortArray[1..2])
        @Assert(otr, 1)
        @Assert(input.length, 2)
        @Assert(input.remainLength, 0)
        @Assert(shortArray==[10, 20], true)
    }

    @TestCase
    public func logTest3(): Unit {
        let arrayStream: ByteBuffer = ByteBuffer()
        encodeUTF8(arrayStream, "love")
        @Assert(arrayStream.bytes() == [0u8, 4, 108, 111, 118, 101], true)

        let ss = decodeUTF8(arrayStream)
        @Assert(ss, "love")
    }
}

public func encodeUTF8(outStream: ByteBuffer, stringToEncode: String) {
    try {
        let encodedString = stringToEncode.toArray()
        let byte1 = UInt8((encodedString.size.unsignedRightShift(8)) & 0xFF)
        let byte2 = UInt8((encodedString.size.unsignedRightShift(0)) & 0xFF)

        outStream.write(byte1)
        outStream.write(byte2)
        outStream.write(encodedString)
    } catch (ex: IllegalArgumentException) {
        throw MqttException(ex)
    }
}

public func decodeUTF8(input: ByteBuffer): String {
    let encodedLength: Int64
    try {
        let uint8Array = readUInt16(input)
        encodedLength = Int64.parse("0x" + toHexString(uint8Array))

        var encodedString: Array<UInt8> = Array<UInt8>(encodedLength, repeat: 0)
        input.read(encodedString)
        let output: String = String.fromUtf8(encodedString)
        // validateUTF8String(output)
        return output
    } catch (ex: IllegalArgumentException) {
        throw MqttException(ex)
    }
}
extend Int64 {
    @OverflowWrapping
    func unsignedRightShift(n: Int64): Int64 {
        if (this < 0) {
            Int64(UInt64(this) >> n)
        } else {
            this >> n
        }
    }
}

func readUInt16(input: InputStream): Array<UInt8> {
    let shortArray: Array<UInt8> = [0u8, 0u8]
    input.read(shortArray[..1])
    input.read(shortArray[1..2])
    return shortArray
}
