// EXEC: cjc %import-path %L %l %f
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*

main(): Int64 {
    let tester = Tester()
    tester.t1()
    0
}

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
