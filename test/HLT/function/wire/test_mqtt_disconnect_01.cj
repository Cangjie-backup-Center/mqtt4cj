// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.io.*

@Test
public class Tester {
    @TestCase
    func t1(): Unit {
        let mqttDisconnect = MqttDisconnect()
        @Assert(mqttDisconnect.toString(), "DISCONNECT")
        @Assert(mqttDisconnect.isMessageIdRequired(), false)
        @Assert(mqttDisconnect.getKey(), "Disc")
        @Assert(mqttDisconnect.getHeader().toString(), "[224, 0]")
    }
}
