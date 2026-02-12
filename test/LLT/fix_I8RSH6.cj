// EXEC: cjc %import-path %L %l %f  --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.time.*
public import std.collection.*
public import std.io.*
public import std.math.*
public import std.sync.*
public import std.net.*
public import std.console.*

/*
main(): Int64 {
    let tester = fix_I8RSH6()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class fix_I8RSH6 {
    let className = "SendReceiveTest"
    let serverURI_tcp = "tcp://broker.emqx.io:1883"
    
    @TestCase
    public func testQos(): Unit {
        var methodName: String = "testStoringstate"
        var mqttClient: ?MqttClient = None
        try {
            mqttClient = MqttClient(serverURI_tcp, methodName)
            var mqttClient = mqttClient.getOrThrow()
            var topicNames: Array<String> = ["testCleanStart_tcp /Topic"]
            var payload: Array<Byte> = ("Message payload " + className + "." + methodName + " First").toArray()
            var mqttTopic: MqttTopic = mqttClient.getTopic(topicNames[0])
            mqttTopic.publish(payload, -1, false)
        } catch (e: Exception) {
            @Assert(true, e.toString().contains("invalid qos"))
        }
    }
}
