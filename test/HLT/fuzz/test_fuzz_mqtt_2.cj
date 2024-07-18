//3rd_party_lib:mqtt4cj/build/release/mqtt4cj
public import mqtt4cj.mqttv3.*
public import std.fs.*
public import std.os.posix.*
public import std.math.*
public import fuzz.fuzz.*
public import std.time.*

var returnFlag: Int32 = 0

public func fuzz_commsTokenStore_getToken(dp: DataProvider): Int32 {
    var token = CommsTokenStore("fuzz")
    try {
        token.getToken(dp.consumeString(10))
    } catch (e: Exception) {
        returnFlag = -1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_commsTokenStore_getToken).startFuzz()
    return 0
}

class SystemHighResolutionTimer <: HighResolutionTimer {
    public func duration(): Duration {
        return DateTime.now().toUnixTimeStamp()
    }
}
