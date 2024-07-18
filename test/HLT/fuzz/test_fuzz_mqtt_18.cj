//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import mqtt4cj.mqttv3.*
public import std.fs.*
public import std.os.posix.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_MqttMessage_setId(dp: DataProvider): Int32 {
    var message = MqttMessage(Array<Byte>())
    try {
        message.setId(dp.consumeInt64())
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_MqttMessage_setId).startFuzz()
    return 0
}
