// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.time.*
public import std.collection.*
public import std.io.*
public import std.math.*
public import std.sync.*
public import std.net.*
public import std.console.*

@Test
public class SSLSessionResumptionTest {
    let className = "test_ssl_session_resumption_01"
    //let serverURI_ws = "ws://broker.emqx.io:8083"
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
