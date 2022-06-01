package packet

from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
import mqtt.packet.*

@Test
public class MqttConnectTest {
    private let clientId = "testClientId"
    private let userName = "userName"
    private let password = "password"
    private let cleanStart = true
    private let keepAlive: Int16 = 100

    private let willPayload = "Will Message"
    private let willDestination = "will/destination"
    private let willQoS: UInt8 = 1

    private let sessionExpiryInterval: Int32 = 60
    private let maxPacketSize: Int32 = 128000
    private let topicAliasMax: Int16 = 5
    private let requestResponseInfo: Bool = true
    private let requestPropblemInfo: Bool = true
    private let authMethod = "PASSWORD"
    private let authData = "secretPassword123".toUtf8Array()
    private let userKey1 = "userKey1"
    private let userKey2 = "userKey2"
    private let userKey3 = "userKey3"
    private let userValue1 = "userValue1"
    private let userValue2 = "userValue2"
    private let userValue3 = "userValue3"

    @TestCase
    public func mqttConnect(): Unit {
        //mqtt 3.1
        let connect = generatePacket()
        let packet = (MqttPacket.parseMessage(connect.getBuf()) as MqttConnect).getOrThrow()
        @Assert(packet.cleanStart, cleanStart)
        @Assert(packet.keepAlive, keepAlive)
        @Assert(packet.clientId, clientId)
        @Assert(packet.userName, userName)
        @Assert(packet.password, password)
        @Assert(packet.willDestination, willDestination)
        @Assert(packet.getWillMessage().qos, willQoS)
        //@Assert(packet.getWillMessage().payload, willPayload.toUtf8Array())

        //mqtt 5.0
        let connectV5 = generatePacket(version: MqttVersion.V5)
        let packetV5 = (MqttPacket.parseMessage(connectV5.getBuf()) as MqttConnect).getOrThrow()
        @Assert(packetV5.cleanStart, cleanStart)
        @Assert(packetV5.keepAlive, keepAlive)
        @Assert(packetV5.clientId, clientId)
        @Assert(packetV5.userName, userName)
        @Assert(packetV5.password, password)
        @Assert(packetV5.willDestination, willDestination)
        @Assert(packetV5.getWillMessage().qos, willQoS)
        //@Assert(packetV5.getWillMessage().payload, willPayload.toUtf8Array())
    }

    //生成数据包
    private func generatePacket(version!: MqttVersion = MqttVersion.V3): MqttConnect {
        let propertie = MqttProperties()
        propertie.setSessionExpiryInterval(sessionExpiryInterval)
        propertie.setMaximumPacketSize(maxPacketSize)
        propertie.setTopicAliasMaximum(topicAliasMax)
        propertie.setRequestResponseInfo(requestResponseInfo)
        propertie.setRequestProblemInfo(requestPropblemInfo)
        propertie.setAuthenticationMethod(authMethod)
        propertie.setAuthenticationData(authData)
        let userDefinedProperties = ArrayList<UserProperty>()
        userDefinedProperties.add(UserProperty(userKey1, userValue1))
        userDefinedProperties.add(UserProperty(userKey2, userValue2))
        userDefinedProperties.add(UserProperty(userKey3, userValue3))
        propertie.setUserProperties(userDefinedProperties)
        let msg = MqttConnect(clientId, keepAlive: keepAlive, propertie: propertie, version: version)
        msg.userName = userName
        msg.password = password
        msg.cleanStart = cleanStart
        let willMsg = MqttMessage(willPayload.toUtf8Array(), qos: willQoS)
        msg.setWillMessage(willMsg)
        msg.willDestination = willDestination
        return msg
    }
}
