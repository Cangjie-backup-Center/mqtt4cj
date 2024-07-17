//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import mqtt4cj.mqttv3.*
public import std.fs.*
public import std.os.posix.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_MqttTopic_init(dp: DataProvider): Int32 {
    var mp = MemoryPersistence()
    mp.open("", "")
    var comm = ClientComms.build(
        MqttAsyncClient.build("ws://broker.emqx.io:8083/mqtt", ""),
        mp,
        TimerPingSender(),
        SystemHighResolutionTimer()
    )
    try {
        MqttTopic(dp.consumeString(10), comm)
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_MqttTopic_init).startFuzz()
    return 0
}

class SystemHighResolutionTimer <: HighResolutionTimer {
    public func duration(): Duration {
        return DateTime.now().toUnixTimeStamp()
    }
}
