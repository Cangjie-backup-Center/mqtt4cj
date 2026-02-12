// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main --no-color --no-progress
import cangjie_tpc::mqtt4cj.mqttv3.*
import std.time.*
import std.sync.*
import std.unittest.*
import std.unittest.testmacro.*
import stdx.crypto.kit.*

@Test
public class Tester {
    @TestCase
    public func build(): Unit {
        let client1 = MqttAsyncClient.build("tcp://broker.emqx.io:1883", "clientId1")
        let client2 = MqttAsyncClient.build("ssl://broker.emqx.io:8883", "clientId2")
        let client3 = MqttClient("ws://broker.emqx.io:8083/mqtt", "clientId3")
        let client4 = MqttClient("wss://broker.emqx.io:8084", "clientId4")

        client4.connect()
        client4.disconnect()
        client4.close()
    }

    @TestCase
    public func pub(): Unit {
        let mqttClient: MqttAsyncClient = MqttAsyncClient.build("ws://broker.emqx.io:8083/mqtt", "clientId")
        let connectToken = mqttClient.connect().waitForCompletion()

        // 发布 "hello" 到 "topic_89"
        let pubToken: IMqttDeliveryToken = mqttClient.publish("topic_89", "hello".toArray(), 2, false)
        println(pubToken.isComplete()) // true
        println(pubToken.getMessageId()) // 1

        mqttClient.disconnect().waitForCompletion()
        mqttClient.close()
    }

    @TestCase
    public func sub(): Unit {
        let mqttClient: MqttClient = MqttClient("ws://broker.emqx.io:8083/mqtt", "clientId1")
        let connectToken = mqttClient.connect()

        // 订阅 "topic_89" 消息由 MyMsgListener 处理
        mqttClient.subscribe("topic_89", MyMsgListener())
        mqttClient.publish("topic_89", "hello".toArray(), 0, false)
        sleep(Duration.second)

        mqttClient.disconnect()
        mqttClient.close()
    }
}

class MyMsgListener <: IMqttMessageListener {
    public func messageArrived(topic: String, message: MqttMessage): Unit {
        let msgstr: String = String.fromUtf8(message.getPayload())
        println("${topic} ${msgstr}")
    }
}
