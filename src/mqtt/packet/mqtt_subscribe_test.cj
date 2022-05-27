package mqtt.packet

from std import unittest.*
from std import unittest.testmacro.*

@Test
public class MqttSubscribeTest {
    private let subscriptionIdentifier: Int64 = 42424242
    private let topicAB = "a/b"
    private let topicCD = "c/d"
    private let topicED = "e/f"
    private let topicGH = "g/h"
    private let userKey1 = "userKey1"
    private let userKey2 = "userKey2"
    private let userKey3 = "userKey3"
    private let userValue1 = "userValue1"
    private let userValue2 = "userValue2"
    private let userValue3 = "userValue3"

    @TestCase
    public func mqttSubscribe(): Unit {
        let subscription = MqttSubscribeData(topicAB, 2) 

        let propertie = MqttProperties()
        let userDefinedProperties = ArrayList<UserProperty>()
        userDefinedProperties.add(UserProperty(userKey1, userValue1))
		userDefinedProperties.add(UserProperty(userKey2, userValue2))
		userDefinedProperties.add(UserProperty(userKey3, userValue3))
        propertie.setUserProperties(userDefinedProperties)
		propertie.setSubscriptionIdentifier(subscriptionIdentifier)
        let msg = MqttSubscribe(ArrayList([subscription]), propertie: propertie, version: MqttVersion.V5)
        println("MqttSubscribe")
        msg.printHex()
    }
}