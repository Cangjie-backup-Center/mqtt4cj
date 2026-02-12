// 3rd_party_lib:mqtt4cj/build/release/mqtt4cj
// 3rd_party_lib_ohos:mqtt4cj/build/aarch64-linux-ohos/release/mqtt4cj
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.time.*
public import std.collection.*
public import std.sync.*
import stdx.crypto.kit.*

@Test
public class Tester {
    let serverURI = "ws://broker.emqx.io:8083/mqtt"

    @TestCase
    func t1(): Unit {
        var methodName: String = "subscribe"
        let subscribeClient = MqttAsyncClient.build(serverURI, methodName+"t11")
        var subscribeToken = subscribeClient.connect()
        subscribeToken.waitForCompletion()
        subscribeClient.subscribe("id", 1, MsgListener())

        methodName = "publish"
        let publishClient = MqttAsyncClient.build(serverURI, methodName+"t12")
        var publishToken = publishClient.connect()
        publishToken.waitForCompletion()
        publishClient.publish("id", MqttMessage("do one thing".toArray()))
        sleep(Duration.millisecond*500)
        subscribeClient.disconnect()
        subscribeClient.close()
        publishClient.disconnect()
        publishClient.close()
    }

    @TestCase
    func t2(): Unit {
        var methodName: String = "subscribe1t2"
        let subscribeClient = MqttAsyncClient.build(serverURI, methodName)
        @Assert(subscribeClient.isConnecting(), false)
        @Assert(subscribeClient.isConnected(), false)
        var subscribeToken = subscribeClient.connect()
        @Assert(subscribeClient.isConnecting(), true)
        @Assert(subscribeClient.isConnected(), false)
        subscribeToken.waitForCompletion()
        @Assert(subscribeClient.isConnecting(), false)
        @Assert(subscribeClient.isConnected(), true)
        subscribeClient.disconnect()
        subscribeClient.close()
    }

    @TestCase
    func t3(): Unit {

        var methodName = "publish2"
        let publishClient = MqttAsyncClient.build(serverURI, methodName+"t31")
        var publishToken = publishClient.connect()
        publishToken.waitForCompletion()
        publishClient.publish("id", MqttMessage("do one thing".toArray()))
        var im = publishClient.getPendingDeliveryTokens()
        var m = im[0] as MqttDeliveryToken
        @Assert(m.getOrThrow().getMessage().getOrThrow().toString(), "do one thing")
        @Assert(im.size, 1)
        sleep(Duration.millisecond*500)

        methodName = "subscribe2"
        let subscribeClient = MqttAsyncClient.build(serverURI, methodName+"t32")
        var subscribeToken = subscribeClient.connect()
        subscribeToken.waitForCompletion()
        subscribeClient.subscribe("id", 1, MsgListener())
        sleep(Duration.millisecond*500)
        im = publishClient.getPendingDeliveryTokens()
        @Assert(im.size, 0)
        subscribeClient.disconnect()
        subscribeClient.close()
        publishClient.disconnect()
        publishClient.close()
    }

    @TestCase
    func t4(): Unit {
        var methodName = "publish4"
        let publishClient = MqttAsyncClient.build(serverURI, methodName)
        var disconnectedOpts = DisconnectedBufferOptions()
        disconnectedOpts.setBufferEnabled(true)
        disconnectedOpts.setBufferSize(2)
        publishClient.setBufferOpts(disconnectedOpts)
        for (i in 0..2) {
            publishClient.publish("id", MqttMessage(i.toString().toArray()))
        }
        @Assert(publishClient.getBufferedMessageCount(), 2)
        try {
            publishClient.publish("id", MqttMessage("last".toArray()))
        } catch (e: Exception) {
            println(e.toString())
        }
        @Assert(publishClient.getBufferedMessageCount(), 2)
        var publishToken = publishClient.connect()
        publishToken.waitForCompletion()
        sleep(Duration.millisecond*500)
        @Assert(publishClient.getBufferedMessageCount(), 0)
    }
}

class MsgListener <: IMqttMessageListener {
    public func messageArrived(topic: String, msg: MqttMessage): Unit {
        println("${topic}: ${msg.toString()}")
        @Assert(msg.toString(), "do one thing")
    }
}