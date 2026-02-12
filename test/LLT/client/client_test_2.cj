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
    let tester = TestClient2()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class TestClient2 {
    @TestCase
    public func test1(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcpt21")
        try {
            mqttClient.connect()
            mqttClient.subscribe("arrr12", None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test2(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcpt22")
        try {
            mqttClient.connect()
            mqttClient.subscribe("arrr12", None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test3(): Unit {
        var flag = true
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp23")
        try {
            mqttClient.connect()
            mqttClient.subscribe(["arrr12"], None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test4(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp24")
        try {
            mqttClient.connect()
            mqttClient.subscribe("arrr12", 0, None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test5(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp25")
        try {
            mqttClient.connect()
            mqttClient.subscribeWithResponse("testRemoteConnect_tcp25")
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test6(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp26")
        try {
            mqttClient.connect()
            mqttClient.subscribeWithResponse("testRemoteConnect_tcp26", None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test7(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp27")
        try {
            mqttClient.connect()
            mqttClient.subscribeWithResponse("testRemoteConnect_tcp27", 0)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test8(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp28")
        try {
            mqttClient.connect()
            mqttClient.subscribeWithResponse("testRemoteConnect_tcp28", 0, None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test9(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp29")
        try {
            mqttClient.connect()
            mqttClient.subscribeWithResponse(["testRemoteConnect_tcp29", "0", "None"])
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }

    @TestCase
    public func test10(): Unit {
        var flag = false
        let methodName = "t1"
        let serverURI = "tcp://broker.emqx.io"
        let mqttClient = MqttClient(serverURI, "testRemoteConnect_tcp210")
        try {
            mqttClient.connect()
            mqttClient.subscribeWithResponse(["testRemoteConnect_tcp210", "0", "None"], None)
            mqttClient.disconnect()
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag, true)
    }
}
