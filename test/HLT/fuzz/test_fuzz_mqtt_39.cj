//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import mqtt4cj.mqttv3.*
public import std.fs.*
public import std.os.posix.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_Logger_log(dp: DataProvider): Int32 {
    let log: Logger = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "CLASS_NAME")
    var mqttlog: MqttLogger= (log as MqttLogger).getOrThrow()
    try {
        mqttlog.log(1,dp.consumeString(10),dp.consumeString(10),dp.consumeString(10),None,None)
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Logger_log).startFuzz()
    return 0
}
