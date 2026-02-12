// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.time.*
public import std.collection.*
public import std.sync.*
public import stdx.crypto.kit.*

@Test
public class Tester {
    let serverURI = "ws://11.22.33.44:8088/mqtt"

    @TestCase
    func t1(): Unit {
        let mqttClient = MqttAsyncClient.build(serverURI, "Publish2")
        var options = MqttConnectOptions()
        options.setConnectionTimeout(Duration.second * 3)
        var connectToken = mqttClient.connect(options, "111", MyActionListener())
        sleep(Duration.millisecond*500)
    }
}

class MyActionListener <: IMqttActionListener {
    public func onSuccess(asyncActionToken: IMqttToken): Unit {
        println("onSuccess")
    }
    public func onFailure(asyncActionToken: IMqttToken, e: Exception): Unit {
        println("onFailure")
    }
}
