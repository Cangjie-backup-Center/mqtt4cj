package mqtt

from std import socket.*
from std import collection.*
from encoding import hex.*
import mqtt.packet.*
import mqtt.utils.*

public class MqttClient {
    var socket: Socket
    var clientId: String
    var version: MqttVersion

    public init(host: String, port: UInt16, clientId: String, version!: MqttVersion = MqttVersion.V3) {
        socket = Socket(SocketNet.TCP, host, port)
        this.clientId = clientId
        this.version = version
    }

    private func send(msg: MqttPacket) {
        if (!socket.isClosed()) {
            println("send message >>> ${msg}")
            socket.write(Array(msg.getBuf()))
        }
    }

    public func connect(keepAlive!: Int16 = 60) {
        socket.connect()
        listenResponse()
        send(MqttConnect(clientId, keepAlive: keepAlive, version: version))
    }

    public func disconnect() {
        send(MqttDisconnect(version: version))
        socket.close()
    }

    public func publish(topic: String, msg: String, qos!: UInt8 = 1) {
        let message = MqttMessage(msg.toUtf8Array(), qos: qos)
        send(MqttPublish(topic, message, packetId: 11, version: version))
    }

    public func subscribe(topic: String, qos!: UInt8 = 1) {
        let subscriptions = ArrayList([MqttSubscribeData(topic, qos)])
        let propertie = MqttProperties()
        propertie.setSubscriptionIdentifier(1234)
        let subPacket = MqttSubscribe(subscriptions, propertie: propertie, version: version)
        subPacket.packetId = 10
        send(subPacket)
    }

    public func unsubscribe(topic: String, qos!: UInt8 = 1) {
        let subscriptions = ArrayList([MqttSubscribeData(topic, qos)])
        let propertie = MqttProperties()
        propertie.setSubscriptionIdentifier(1234)
        let unsubPacket = MqttUnsubscribe(subscriptions, propertie: propertie, version: version)
        send(unsubPacket)
    }

    private func listenResponse() {
        spawn {
             => loopResponse()
        }
    }

    private func loopResponse() {
        var packetType = Array<UInt8>(1, item: 0)
        while (true) {
            socket.read(packetType)
            var varLenBuf = Array<UInt8>(4, item: 0)
            socket.read(varLenBuf)

            let lenBuf = ArrayList<UInt8>()
            lenBuf.addAll(varLenBuf)
            let len = Int64(MqttDataUtils.readVarByteLength(lenBuf))
            if (len > 0) {
                if (len >= 4) {
                    var buf = Array<UInt8>(len - lenBuf.size(), item: 0)
                    socket.read(buf)
                    lenBuf.addAll(buf)
                }

                let msg = MqttPacket.parseMessage(packetType[0], len, lenBuf, version: version)
                println("receive message >> ${msg}")
                let f = match (msg) {
                    case conAck: MqttConnAck => {println("connect")}
                    case subAck: MqttSubAck => {println("subscribe")}
                    case unsubAck: MqttUnsubAck => {println("unsubscribe")}
                    case disconnect: MqttDisconnect => {println("disconnect")}
                    case pubMsg: MqttPublish =>
                        {
                            if (pubMsg.qos == 1) {
                                send(MqttPubAck(packetId: pubMsg.packetId, version: version))
                            } else if (pubMsg.qos == 2) {
                                send(MqttPubRec(packetId: pubMsg.packetId, version: version))
                            }
                        }
                    case pubRec: MqttPubRec => {send(MqttPubRel(packetId: pubRec.packetId, version: version))}
                    case pubRel: MqttPubRel => {send(MqttPubComp(packetId: pubRel.packetId, version: version))}
                    case _ => {}
                }
                f()
            }

            sleep(1000)
        }
    }
}
