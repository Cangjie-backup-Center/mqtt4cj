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
    let tester = SendReceiveTest()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class SendReceiveTest {
    let className = "SendReceiveTest"
    let serverURI_tcp = "tcp://broker.emqx.io:1883"
    let serverURI_tls = "ssl://broker.emqx.io:8883"
    let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "SendReceiveTest")

    func info1(str: ToString): Unit {
        log.info("SendReceiveTest", "", str.toString())
    }
    func error(str: ToString): Unit {
        log.error("SendReceiveTest", "", str.toString())
    }

    @TestCase
    public func testLargeMessage_tcp(): Unit {
        var methodName: String = "testLargeMessage_tcp"
        var mqttClient: ?MqttClient = None
        try {
            mqttClient = MqttClient(serverURI_tcp, methodName)
            var mqttClient = mqttClient.getOrThrow()
            var mqttV3Receiver: MqttV3Receiver = MqttV3Receiver(mqttClient, false)
            mqttClient.setCallback(mqttV3Receiver)
            mqttClient.connect()

            var largeSize = 1024
            var topicNames: Array<String> = ["testLargeMessage/Topic"]
            var topicQos: Array<Int64> = [0]
            var message = Array<Byte>(largeSize, repeat: 115)

            mqttClient.subscribe(topicNames, topicQos)
            mqttClient.unsubscribe(topicNames)
            mqttClient.subscribe(topicNames, topicQos)
            var mqttTopic = mqttClient.getTopic(topicNames[0])
            mqttTopic.publish(message, 0, false)

            var ok = mqttV3Receiver.validateReceipt(topicNames[0], 0, message)
            if (!ok) {
                throw Exception("receive error")
            }
        } catch (exception: Exception) {
            @Assert("",exception.toString())
        } finally {
            try {
                if (mqttClient.isSome()) {
                    mqttClient.getOrThrow().disconnect()
                    mqttClient.getOrThrow().close()
                }
            } catch (exception: Exception) {
            }
        }
    }

}

public class MqttV3Receiver <: MqttCallback {
    let automaticReconnect: Bool
    let client: IMqttClient
    static let className: String = "MqttV3Receiver"
    static let TRACE_GROUP: String = "Test"
    private let reportStream: ConsoleWriter = Console.stdOut
    private var reportConnectionLoss = true
    private var connected = false
    private var clientId: String = ""
    private var receivedMessages = ArrayList<ReceivedMessage>()
    private var lock: Monitor = Monitor()

    init(client: IMqttClient, isAutomaticReconnect: Bool) {
        this.automaticReconnect = isAutomaticReconnect
        this.client = client
    }

    public func connectionLost(_: Exception): Unit {
    }

    public func messageArrived(topic: String, message: MqttMessage): Unit {
        synchronized(lock) {
            var methodName = "messageArrived"
            receivedMessages.add(ReceivedMessage(topic, message))
            lock.notifyAll()
        }
    }

    public func deliveryComplete(_: IMqttDeliveryToken): Unit {
    }

    public func connectComplete(_: Bool, _: String): Unit {
    }

    public func validateReceipt(sendTopic: String, expectedQos: Int64, sentBytes: Array<Byte>): Bool {
        var methodName: String = "validateReceipt"
        var waitMilliseconds = 6000
        var receivedMessage = receiveNext(waitMilliseconds)
        if (receivedMessage.isNone()) {
            return false
        }

        if (!(sendTopic == (receivedMessage.getOrThrow().topic))) {
            return false
        }

        if (sentBytes != receivedMessage.getOrThrow().message.getPayload()) {
            return false
        }

        if (expectedQos != receivedMessage.getOrThrow().message.getQos()) {
            return false
        }
        return true
    }

    public func receiveNext(waitMilliseconds: Int64): ?ReceivedMessage {
        synchronized(lock) {
            var methodName = "receiveNext"

            var receivedMessage: ?ReceivedMessage = None
            if (receivedMessages.isEmpty()) {
                lock.wait(timeout: Duration.millisecond * waitMilliseconds)
            }
            if (!receivedMessages.isEmpty()) {
                receivedMessage = receivedMessages.remove(at: 0)
            }

            return receivedMessage
        }
    }
}

public class ReceivedMessage {
    public var topic: String
    public var message: MqttMessage

    public init(topic: String, message: MqttMessage) {
        this.topic = topic
        this.message = message
    }
}
