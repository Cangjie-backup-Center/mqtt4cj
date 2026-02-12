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
    let tester = testQos0()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class testQos0 {
    let className = "testQos0"
    let serverURI_tcp = "tcp://broker.emqx.io:1883"
    
    @TestCase
    public func testQos0(): Unit {
        var methodName: String = "testStoringstate"
        var mqttClient: ?MqttClient = None
        try {
            mqttClient = MqttClient(serverURI_tcp, methodName)
            var mqttClient = mqttClient.getOrThrow()

            mqttClient.connect()

            var topicNames: Array<String> = ["testQos0 /Topic"]
            //set topic 0
            var topicQos: Array<Int64> = [0]
            mqttClient.subscribe(topicNames, topicQos)

            var payload: Array<Byte> = ("Message payload " + className + "." + methodName + " First").toArray()
            var mqttTopic: MqttTopic = mqttClient.getTopic(topicNames[0])
            mqttTopic.publish(payload, 0, false)
        } catch (e: Exception) {
            throw e
        } finally {
            try {
                mqttClient.getOrThrow().disconnect()
            } catch (exception: Exception) {
                // do nothing
            }

            try {
                mqttClient.getOrThrow().close()
            } catch (exception: Exception) {
                // do nothing
            }
        }
    }
}
