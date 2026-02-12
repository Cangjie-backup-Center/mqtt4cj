// DEPENDENCE: ../LLT/log.cj
// EXEC: cjc %import-path %L %l %f log.cj --test
// EXEC: ./main --no-color --no-progress --show-all-output
import cangjie_tpc::mqtt4cj.mqttv3.*
import std.time.*
import std.sync.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class Tester {
    @TestCase
    public func sub(): Unit {
        let mqttClient: MqttClient = MqttClient("ssl://broker.emqx.io:8883", "clientIdsub1")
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
