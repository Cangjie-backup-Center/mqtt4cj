//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import mqtt4cj.mqttv3.*
public import std.fs.*
public import std.os.posix.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_MqttConnectOptions_setPassword(dp: DataProvider): Int32 {
    var conn = MqttConnectOptions()
    try {
        var arr: Array<Rune> = [Rune(dp.consumeUInt16())]
        conn.setPassword(arr)
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_MqttConnectOptions_setPassword).startFuzz()
    return 0
}
