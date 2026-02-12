// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.fs.*
public import std.io.*
public import std.net.*
public import stdx.net.tls.*
import stdx.net.tls.common.*
public import std.collection.HashMap
public import std.time.{DateTime}

/*
main(): Int64 {
    let tester = TestClient()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class TestClient {
    @TestCase
    public func test01(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp")
        try {
            mqttClient.connectWithResult(MqttConnectOptions())
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test02(): Unit {
        var flag = true
        try {
            MqttClient.generateClientId()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test03(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp3")
        try {
            mqttClient.connect()
            mqttClient.disconnect(Duration.nanosecond)
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test04(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp4")
        try {
            mqttClient.connect()
            mqttClient.disconnectForcibly()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test05(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp5")
        try {
            mqttClient.connect()
            mqttClient.disconnectForcibly(Duration.nanosecond, Duration.nanosecond)
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test06(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp6")
        try {
            mqttClient.connect()
            mqttClient.disconnectForcibly(Duration.nanosecond)
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test07(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp7")
        try {
            mqttClient.connect()
            mqttClient.subscribe("sub1")
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test08(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp5")
        try {
            mqttClient.connect()
            mqttClient.disconnectForcibly(Duration.nanosecond, Duration.nanosecond, false)
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test09(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp7")
        try {
            mqttClient.connect()
            mqttClient.subscribe(["arr1", "arr2"])
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test10(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp7")
        try {
            mqttClient.connect()
            mqttClient.subscribe("arrr12", 0)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }
}
