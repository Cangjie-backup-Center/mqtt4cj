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
    let tester = SSLSessionResumptionTest()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class SSLSessionResumptionTest {
    let className = "SSLSessionResumptionTest"
    let serverURI_ssl = "ssl://broker.emqx.io:8883"
    let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, className)

    func info1(str: ToString): Unit {
        log.info("SendReceiveTest", "", str.toString())
    }
    func error(str: ToString): Unit {
        log.error("SendReceiveTest", "", str.toString())
    }

    @TestCase
    public func testSSLSessionInvalidated(): Unit {
        var options: MqttConnectOptions = MqttConnectOptions()

        var mqttClient: MqttClient = MqttClient(serverURI_ssl, "SSLSessionResumptionTest")

        info1("Connecting to: " + serverURI_ssl)
        mqttClient.connect(options)

        sleep(Duration.millisecond*500)

        info1("Disconnetting...")
        mqttClient.disconnect()

        sleep(Duration.millisecond*500)

        info1("Connecting again... Paho will not be able to perform an abbreviated SSL handshake")
        mqttClient.connect(options)

        sleep(Duration.millisecond*500)

        info1("Disconnetting...")
        mqttClient.disconnect()
    }
}
