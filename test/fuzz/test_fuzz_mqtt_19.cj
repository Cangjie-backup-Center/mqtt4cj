//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.fs.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_MqttReceivedMessage_setMessageId(dp: FuzzDataProvider): Int32 {
    var message = MqttReceivedMessage()
    try {
        message.setMessageId(dp.consumeInt64())
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_MqttReceivedMessage_setMessageId).startFuzz()
    return 0
}
