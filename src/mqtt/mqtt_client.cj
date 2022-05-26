package mqtt

from std import socket.*
from std import collection.*
from encoding import hex.*
import mqtt.packet.*

public class MqttClient {
    var socket: Socket
    var clientId: String
    var version: MqttVersion

    public init(ip: String, port: UInt16, clientId: String, version!: MqttVersion = MqttVersion.V3) {
        socket = Socket(SocketNet.TCP, ip, port)
        this.clientId = clientId
        this.version = version
    }

    private func send(msg: MqttPacket) {
        if (!socket.isClosed()) {
            println("send message >>> ${msg}")
            socket.write(Array(msg.getBuf()))
        }
    }

    public func connect(keepalive: UInt16) {
        socket.connect()
        listenResponse()
        let con = MqttConnect(clientId, keepalive, version)
        send(con)
    }

    public func disconnect() {
        let buffer_write: Array<UInt8> = [0xE0, 0x00]
        var res = socket.write(buffer_write)
        socket.close()
    }

    public func subscribe(topic: String, qos: UInt8) {
        let subscription = MqttSubscribeData(topic, qos)
        let propertie = MqttProperties()
        propertie.setSubscriptionIdentifier(1234)
        let con = MqttSubscribe(subscription, propertie, version)
        send(con)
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

                let msg = MqttPacket.parseMessage(packetType[0], len, lenBuf)
                println("receive message >> ${msg}")
            }

            sleep(1000)
        }
    }
}
