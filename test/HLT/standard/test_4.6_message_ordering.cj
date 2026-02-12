// EXEC: cjc %import-path %L %l %f  --test
// EXEC: ./main --no-color --no-progress --show-all-output
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.time.*
public import std.collection.*
public import std.collection.concurrent.*
public import std.io.*
public import std.math.*
public import std.sync.*
public import std.net.*
public import std.console.*

/*
main(): Int64 {
    let tester = Messageordering()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/
let waitTime=Duration.second*10
@Test
public class Messageordering {
    let className = "Messageordering"
    let serverURI_tcp = "tcp://broker.emqx.io:1883"

    @TestCase
    public func test(): Unit {
        var methodName: String = "Messageordering"
        var mqttClient: ?MqttClient = None
        try {
            mqttClient = MqttClient(serverURI_tcp, methodName)
            var mqttClient = mqttClient.getOrThrow()
            var mqttV3Receiver = MqttV3Receiver(mqttClient, false)
            mqttClient.setCallback(mqttV3Receiver)

            mqttClient.connect()

            let topicNames: Array<String> = ["Messagereceipt_4.6 /Topic"]
            let topicQos: Array<Int64> = [0]
            mqttClient.subscribe(topicNames, topicQos)

            let payload: Array<Byte> = ("Message payload " + className + "." + methodName + " First").toArray()
            var mqttTopic: MqttTopic = mqttClient.getTopic(topicNames[0])

                let mqttClient1 = MqttClient(serverURI_tcp, "Messagereceipt_4.62")
                let mqttV3Receiver1 = MqttV3Receiver(mqttClient1, false)
                mqttClient1.setCallback(mqttV3Receiver1)
                mqttClient1.connect()
                mqttClient1.subscribe(topicNames, topicQos)
            
                let mqttClient2 = MqttClient(serverURI_tcp, "Messagereceipt_4.63")
                let mqttV3Receiver2 = MqttV3Receiver(mqttClient2, false)
                mqttClient2.setCallback(mqttV3Receiver2)
                mqttClient2.connect()
                mqttClient2.subscribe(topicNames, 1)
            
            
                let mqttClient3 = MqttClient(serverURI_tcp, "Messagereceipt_4.64")
                let mqttV3Receiver3 = MqttV3Receiver(mqttClient3, false)
                mqttClient3.setCallback(mqttV3Receiver3)
                mqttClient3.connect()
                mqttClient3.subscribe(topicNames, 2)
            
            let fut: Future<Bool> = spawn {=>
                var mqttTopic1: MqttTopic = mqttClient1.getTopic(topicNames[0])
                mqttTopic1.publish(payload, 0, false)
                var ok = mqttV3Receiver1.validateReceipt(topicNames[0], 0, payload)
                if (!ok) {
                    return false
                }
                return true
            }

            let fut2: Future<Bool> = spawn {
                var mqttTopic2: MqttTopic = mqttClient2.getTopic(topicNames[0])
                var ok = mqttV3Receiver2.validateReceipt(topicNames[0], 0, payload) //订阅为qos1，发布为qos0，取两者最小值接收仍为qos0
                if (!ok) {
                    return false
                }
                return true
            }

            let fut3: Future<Bool> = spawn {
                var mqttTopic3: MqttTopic = mqttClient3.getTopic(topicNames[0])
                var ok = mqttV3Receiver3.validateReceipt(topicNames[0], 0, payload) //订阅为qos2，发布为qos0，取两者最小值接收仍为qos0
                if (!ok) {
                    return false
                }
                return true
            }

            let res: Option<Bool> = try{fut.get(waitTime)}catch(_:TimeoutException){None}
            match (res) {
                case Some(v) => if (!v) {
                    throw Exception("Receive failed2")
                }
                case None => throw Exception("Receive failed3")
            }

            let res2: Option<Bool> = try{fut2.get(waitTime)}catch(_:TimeoutException){None}
            match (res2) {
                case Some(v) => if (!v) {
                    throw Exception("Receive failed2")
                }
                case None => throw Exception("Receive failed3")
            }

            let res3: Option<Bool> = try{fut3.get(waitTime)}catch(_:TimeoutException){None}
            match (res3) {
                case Some(v) => if (!v) {
                    throw Exception("Receive failed2")
                }
                case None => throw Exception("Receive failed3")
            }
        } catch (e: Exception) {
            throw e
        } finally {
            try {
                mqttClient.getOrThrow().disconnect()
            } catch (exception: Exception) {
                // do nothing
            }

            try {
                mqttClient.getOrThrow().close()
            } catch (exception: Exception) {
                // do nothing
            }
        }
    }
}

public class MqttV3Receiver <: MqttCallback {
    let automaticReconnect: Bool
    let client: IMqttClient
    static let className: String = "MqttV3Receiver_4.6"
    static let TRACE_GROUP: String = "Test"
    private let reportStream: ConsoleWriter = Console.stdOut
    private var reportConnectionLoss = true
    private var connected = false
    private var clientId: String = ""
    private var receivedMessages = LinkedBlockingQueue<ReceivedMessage>()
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
        var receivedMessage = receiveNext()
        if (receivedMessage.isNone()) {
            println("None")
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

    public func receiveNext(): ?ReceivedMessage {
        var receivedMessage: ?ReceivedMessage = receivedMessages.remove(waitTime)
        return receivedMessage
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
