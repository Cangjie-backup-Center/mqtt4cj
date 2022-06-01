package packet

from std import unittest.*
from std import unittest.testmacro.*
import mqtt.packet.*

@Test
public class MqttConnAckTest {
    private let sessionPresent: Bool = true
    private let reasonCode: UInt8 = MqttReturnCode.RETURN_CODE_SERVER_MOVED
    private let retainAvailableAdvertisement: Bool = true
    private let sessionExpiryInterval: Int32 = 60
    private let maximumPacketSize: Int32 = 128000
    private let maximumQoS: UInt8 = 1
    private let receiveMaximum: Int16 = 100
    private let topicAliasMaximum: Int16 = 100
    private let serverKeepAlive: Int16 = 60
    private let assignedClientIdentifier = "AssignedClientId"
    private let reasonString = "Everything is fine."
    private let wildcardSubscriptionsAvailable: Bool = true
    private let subscriptionIdentifiersAvailable: Bool = true
    private let sharedSubscriptionAvailable: Bool = true
    private let responseInfo = "assignedTopicForSession"
    private let serverReference = "127.0.0.1"
    private let authMethod = "PASSWORD"
	private let authData = "secretPassword123".toUtf8Array()
    private let userKey1 = "userKey1"
    private let userKey2 = "userKey2"
    private let userKey3 = "userKey3"
    private let userValue1 = "userValue1"
    private let userValue2 = "userValue2"
    private let userValue3 = "userValue3"

    @TestCase
    public func mqttConnArk(): Unit {
        //mqtt 3.1
        let conAck = generatePacket()
        let packet = (MqttPacket.parseMessage(conAck.getBuf()) as MqttConnAck).getOrThrow()
        @Assert(packet.sessionPresentFlags, sessionPresent)
        @Assert(packet.reasonCode, reasonCode)

        //mqtt 5.0
        let conAckV5 = generatePacket(version: MqttVersion.V5)
        let packetV5 = (MqttPacket.parseMessage(conAckV5.getBuf()) as MqttConnAck).getOrThrow()
        @Assert(packetV5.sessionPresentFlags, sessionPresent)
        @Assert(packetV5.reasonCode, reasonCode)
    }

    //生成数据包
    private func generatePacket(version!: MqttVersion = MqttVersion.V3): MqttConnAck {
        let propertie = MqttProperties()
		
		propertie.setReceiveMaximum(receiveMaximum)
		propertie.setMaximumQoS(maximumQoS)
		propertie.setRetainAvailable(retainAvailableAdvertisement)
		propertie.setMaximumPacketSize(maximumPacketSize)
		propertie.setAssignedClientIdentifier(assignedClientIdentifier)
		propertie.setTopicAliasMaximum(topicAliasMaximum)
		propertie.setReasonString(reasonString)
        propertie.setSessionExpiryInterval(sessionExpiryInterval)

		//propertie.setRequestResponseInfo(requestResponseInfo)
		//propertie.setRequestProblemInfo(requestPropblemInfo)
        //propertie.setAuthenticationMethod(authMethod)
		//propertie.setAuthenticationData(authData)
        let userDefinedProperties = ArrayList<UserProperty>()
        userDefinedProperties.add(UserProperty(userKey1, userValue1))
		userDefinedProperties.add(UserProperty(userKey2, userValue2))
		userDefinedProperties.add(UserProperty(userKey3, userValue3))
        propertie.setUserProperties(userDefinedProperties)

        propertie.setWildcardSubscriptionsAvailable(wildcardSubscriptionsAvailable)
		propertie.setSubscriptionIdentifiersAvailable(subscriptionIdentifiersAvailable)
		propertie.setSharedSubscriptionAvailable(sharedSubscriptionAvailable)
		propertie.setServerKeepAlive(serverKeepAlive)
		propertie.setResponseInfo(responseInfo)
		propertie.setServerReference(serverReference)
		propertie.setAuthenticationMethod(authMethod)
		propertie.setAuthenticationData(authData)

        let msg = MqttConnAck(propertie: propertie)
        msg.sessionPresentFlags = sessionPresent
        msg.reasonCode = reasonCode
        return msg
    }
}
