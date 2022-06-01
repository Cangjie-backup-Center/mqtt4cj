package utils

from std import unittest.*
from std import unittest.testmacro.*
from encoding import hex.*
import mqtt.utils.*

@Test
public class MqttDataUtilsTest {

    @TestCase
    public func lengthBufTset(): Unit {
        @Assert(toHexString(Array<UInt8>(MqttDataUtils.generateVarLengthBuf(127))), "7f")
        @Assert(toHexString(Array<UInt8>(MqttDataUtils.generateVarLengthBuf(16383))), "ff7f")
        @Assert(toHexString(Array<UInt8>(MqttDataUtils.generateVarLengthBuf(2097151))), "ffff7f")
        @Assert(toHexString(Array<UInt8>(MqttDataUtils.generateVarLengthBuf(268435455))), "ffffff7f")
    }

    @TestCase
    public func readVarByteLength(): Unit {
        @Assert(MqttDataUtils.readVarByteLength(MqttDataUtils.uInt32ToByteBuf(0x7f000000)), Int32(127))
        @Assert(MqttDataUtils.readVarByteLength(MqttDataUtils.uInt32ToByteBuf(0xff7f0000)), Int32(16383))
        @Assert(MqttDataUtils.readVarByteLength(MqttDataUtils.uInt32ToByteBuf(0xffff7f00)), Int32(2097151))
        @Assert(MqttDataUtils.readVarByteLength(MqttDataUtils.uInt32ToByteBuf(0xffffff7f)), Int32(268435455))
    }
}