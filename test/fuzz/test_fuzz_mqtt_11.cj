//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.fs.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_MqttDefaultFilePersistence_get(dp: FuzzDataProvider): Int32 {
    var mdf = MqttDefaultFilePersistence(dp.consumeString(10))
    try {
        mdf.get(dp.consumeString(10))
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_MqttDefaultFilePersistence_get).startFuzz()
    return 0
}
