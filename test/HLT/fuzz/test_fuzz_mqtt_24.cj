//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import mqtt4cj.mqttv3.*
public import std.fs.*
public import std.os.posix.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_MqttConnectOptions_setSkipPortDuringHandshake(dp: DataProvider): Int32 {
    var conn = MqttConnectOptions()
    try {
        conn.setSkipPortDuringHandshake(dp.consumeBool())
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_MqttConnectOptions_setSkipPortDuringHandshake).startFuzz()
    return 0
}
