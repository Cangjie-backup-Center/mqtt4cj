package mqtt.packet

from std import unittest.*
from std import unittest.testmacro.*

@Test
public class MqttConnAckTest {
    private let sessionPresent: Bool = true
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
        msg.sessionPresentFlags = true
        msg.reasonCode = MqttReturnCode.RETURN_CODE_SERVER_MOVED
        println("MqttConnAck")
        msg.printHex()
    }
}
