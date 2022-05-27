package mqtt.packet

from std import unittest.*
from std import unittest.testmacro.*

@Test
public class MqttConnectTest {
    private let clientId = "testClientId"
    private let userName = "userName"
    private let password = "password"
    private let cleanStart = true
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
        let msg = MqttConnect(clientId, propertie: propertie, version: MqttVersion.V5)
        msg.userName = userName
        msg.password = password
        msg.cleanStart = cleanStart
        println("MqttConnect")
        msg.printHex()
    }
}
