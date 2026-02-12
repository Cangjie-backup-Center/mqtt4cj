// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.time.*
public import std.collection.*
public import std.sync.*
public import stdx.encoding.base64.*
public import stdx.encoding.url.*
public import stdx.encoding.hex.*
public import stdx.net.http.*
public import stdx.net.tls.*
import stdx.net.tls.common.*
public import std.convert.*
public import std.fs.*
public import std.io.*
public import std.math.*
public import std.overflow.*
public import std.regex.*
public import std.net.*
public import std.sync.*
public import std.unicode.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.runtime.*
public import stdx.log.*
public import std.console.*

/*
main(): Int64 {
    let tester = Tester()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount

}
*/
@Test
public class Tester {
    let tcpServerURI = "tcp://11.22.33.44:8083"
    let wsServerURI = "ws://11.22.33.44:8083"
    let wssServerURI = "wss://11.22.33.44:8083"

    @TestCase
    func t1(): Unit {
        try {
            let mqttClient = MqttAsyncClient.build(tcpServerURI, "Publish1")
            var options = MqttConnectOptions()
            options.setConnectionTimeout(Duration.second * 3)
            var connectToken = mqttClient.connect(options, "111", TcpMyActionListener())

            connectToken.waitForCompletion()
            sleep(Duration.millisecond*500)
        } catch (e: MqttException) {
            @Assert(e.toString().contains("SocketTimeoutException: Failed to connect"), true)
        }
    }

    @TestCase
    func t2(): Unit {
        var isException = false
        try {
            let mqttClient = MqttAsyncClient.build(wsServerURI, "Publish1")
            var options = MqttConnectOptions()
            // options.setConnectionTimeout(Duration.second * 3)
            var connectToken = mqttClient.connect(options, "111", WsMyActionListener())

            connectToken.waitForCompletion()
            sleep(Duration.millisecond*500)
        } catch (e: MqttException) {
            isException = true
        }
        @Assert(isException, true)
    }

    @TestCase
    func t3(): Unit {
        var isException = false
        try {
            let mqttClient = MqttAsyncClient.build(wssServerURI, "Publish1")
            var options = MqttConnectOptions()
            options.setConnectionTimeout(Duration.second * 4)
            var connectToken = mqttClient.connect(options, "111", WssMyActionListener())

            connectToken.waitForCompletion()
            sleep(Duration.millisecond*500)
        } catch (e: MqttException) {
            isException = true
        }
        @Assert(isException, true)
    }
}
class TcpMyActionListener <: IMqttActionListener {
    public func onSuccess(asyncActionToken: IMqttToken): Unit {
        println("onSuccess")
    }
    public func onFailure(asyncActionToken: IMqttToken, e: Exception): Unit {
        @Assert(asyncActionToken.getException().toString().contains("SocketTimeoutException: Failed to connect"), true)
        println("tcpOnFailure")
    }
}

class WsMyActionListener <: IMqttActionListener {
    public func onSuccess(asyncActionToken: IMqttToken): Unit {
        println("onSuccess")
    }
    public func onFailure(asyncActionToken: IMqttToken, e: Exception): Unit {
        println("wsOnFailure")
    }
}

class WssMyActionListener <: IMqttActionListener {
    public func onSuccess(asyncActionToken: IMqttToken): Unit {
        println("onSuccess")
    }
    public func onFailure(asyncActionToken: IMqttToken, e: Exception): Unit {
        println("wssOnFailure")
    }
}