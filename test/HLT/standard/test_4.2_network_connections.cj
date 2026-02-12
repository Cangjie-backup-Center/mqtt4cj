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
import stdx.crypto.kit.*

/*
main(): Int64 {
    let tester = networkconnection()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class networkconnection {
    let serverURI_tcp = "tcp://broker.emqx.io:1883"
    let serverURI_tls = "ssl://broker.emqx.io:8883"
    let serverURI_ws = "ws://broker.emqx.io:8083"
    let serverURI_wss = "wss://broker.emqx.io:8084"

    @TestCase
    public func testconn_tcp(): Unit {
        var mqttClient: ?MqttClient = None
        try {
           mqttClient = MqttClient(serverURI_tcp, "testConnect_tcp")
            var mqttClient = mqttClient.getOrThrow()
            mqttClient.connect()
            mqttClient.disconnect()
        } catch (e: Exception) {
            @Assert("",e.toString())
        } finally {
            if (mqttClient.isSome()) {
                mqttClient.getOrThrow().close()
            }
        }
    }

    @TestCase
    public func testconn_tls(): Unit {
        var mqttClient: ?MqttClient = None
        try {
           mqttClient = MqttClient(serverURI_tls, "testConnect_tcp")
            var mqttClient = mqttClient.getOrThrow()
            mqttClient.connect()
            mqttClient.disconnect()
        } catch (e: Exception) {
            @Assert("",e.toString())
        } finally {
            if (mqttClient.isSome()) {
                mqttClient.getOrThrow().close()
            }
        }
    }

    @TestCase
    public func testconn_ws(): Unit {
        var mqttClient: ?MqttClient = None
        try {
           mqttClient = MqttClient(serverURI_ws, "testConnect_tcp")
            var mqttClient = mqttClient.getOrThrow()
            mqttClient.connect()
            mqttClient.disconnect()
        } catch (e: Exception) {
            @Assert("",e.toString())
        } finally {
            if (mqttClient.isSome()) {
                mqttClient.getOrThrow().close()
            }
        }
    }

    @TestCase
    public func testconn_wss(): Unit {
        var mqttClient: ?MqttClient = None
        try {
           mqttClient = MqttClient(serverURI_wss, "testConnect_tcp")
            var mqttClient = mqttClient.getOrThrow()
            mqttClient.connect()
            mqttClient.disconnect()
        } catch (e: Exception) {
            @Assert("",e.toString())
        } finally {
            if (mqttClient.isSome()) {
                mqttClient.getOrThrow().close()
            }
        }
    }

}


