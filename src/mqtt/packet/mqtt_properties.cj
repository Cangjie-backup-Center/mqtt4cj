package mqtt.packet

from std import collection.*

public class MqttProperties {
    static let PAYLOAD_FORMAT_INDICATOR_IDENTIFIER: UInt8 = 0x01
    static let MESSAGE_EXPIRY_INTERVAL_IDENTIFIER: UInt8 = 0x02
    static let CONTENT_TYPE_IDENTIFIER: UInt8 = 0x03
    static let RESPONSE_TOPIC_IDENTIFIER: UInt8 = 0x08
    static let CORRELATION_DATA_IDENTIFIER: UInt8 = 0x09
    static let SUBSCRIPTION_IDENTIFIER: UInt8 = 0x0B

    static let SUBSCRIPTION_IDENTIFIER_MULTI: UInt8 = 0x7E
    static let SUBSCRIPTION_IDENTIFIER_SINGLE: UInt8 = 0x7F

    static let SESSION_EXPIRY_INTERVAL_IDENTIFIER: UInt8 = 0x11
    static let ASSIGNED_CLIENT_IDENTIFIER_IDENTIFIER: UInt8 = 0x12
    static let SERVER_KEEP_ALIVE_IDENTIFIER: UInt8 = 0x13
    static let AUTH_METHOD_IDENTIFIER: UInt8 = 0x15
    static let AUTH_DATA_IDENTIFIER: UInt8 = 0x16
    static let REQUEST_PROBLEM_INFO_IDENTIFIER: UInt8 = 0x17
    static let WILL_DELAY_INTERVAL_IDENTIFIER: UInt8 = 0x18
    static let REQUEST_RESPONSE_INFO_IDENTIFIER: UInt8 = 0x19
    static let RESPONSE_INFO_IDENTIFIER: UInt8 = 0x1A
    static let SERVER_REFERENCE_IDENTIFIER: UInt8 = 0x1C
    static let REASON_STRING_IDENTIFIER: UInt8 = 0x1F

    static let RECEIVE_MAXIMUM_IDENTIFIER: UInt8 = 0x21
    static let TOPIC_ALIAS_MAXIMUM_IDENTIFIER: UInt8 = 0x22
    static let TOPIC_ALIAS_IDENTIFIER: UInt8 = 0x23
    static let MAXIMUM_QOS_IDENTIFIER: UInt8 = 0x24
    static let RETAIN_AVAILABLE_IDENTIFIER: UInt8 = 0x25
    static let USER_DEFINED_PAIR_IDENTIFIER: UInt8 = 0x26
    static let MAXIMUM_PACKET_SIZE_IDENTIFIER: UInt8 = 0x27
    static let WILDCARD_SUB_AVAILABLE_IDENTIFIER: UInt8 = 0x28
    static let SUBSCRIPTION_AVAILABLE_IDENTIFIER: UInt8 = 0x29
    static let SHARED_SUBSCRIPTION_AVAILABLE_IDENTIFIER: UInt8 = 0x2A

    private var validProperties = Array<UInt8>()

    // Properties, sorted by Type
    // Byte
    private var payloadFormat = MqSetData(false)
    private var requestProblemInfo = MqSetData(false)
    private var requestResponseInfo = MqSetData(false)
    private var maximumQoS = MqSetData(UInt8(0))
    private var retainAvailable = MqSetData(false)
    private var wildcardSubscriptionsAvailable = MqSetData(false)
    private var subscriptionIdentifiersAvailable = MqSetData(false)
    private var sharedSubscriptionAvailable = MqSetData(false)

    // Two Byte Integer
    private var serverKeepAlive = MqSetData(Int16(0))
    private var receiveMaximum = MqSetData(Int16(0))
    private var topicAliasMaximum = MqSetData(Int16(0))
    private var topicAlias = MqSetData(Int16(0))
    // Four Byte Integer
    private var messageExpiryInterval = MqSetData(Int32(0))
    private var sessionExpiryInterval = MqSetData(Int32(0))
    private var willDelayInterval = MqSetData(Int32(0))
    private var maximumPacketSize = MqSetData(Int32(0))

    // UTF-8 encoded String
    private var contentType = MqSetData("")
    private var responseTopic = MqSetData("")
    private var assignedClientIdentifier = MqSetData("")
    private var authenticationMethod = MqSetData("")
    private var responseInfo = MqSetData("")
    private var serverReference = MqSetData("")
    private var reasonString = MqSetData("")

    // Binary Data
    private var correlationData = MqSetData(Array<UInt8>())
    private var authenticationData = MqSetData(Array<UInt8>())

    private var subscribeSubscriptionIdentifier = MqSetData(Int64(0))

    private var userProperties = MqSetData(ArrayList<UserProperty>())

    public init() {}

    public init(validProperties: Array<UInt8>) {
        this.validProperties = validProperties
    }

    public func setValidProperties(validProperties: Array<UInt8>) {
        this.validProperties = validProperties
    }

    public func setSessionExpiryInterval(sessionExpiryInterval: Int32) {
        this.sessionExpiryInterval = MqSetData(true, sessionExpiryInterval)
    }

    public func setMaximumPacketSize(maximumPacketSize: Int32) {
        this.maximumPacketSize = MqSetData(true, maximumPacketSize)
    }

    public func setTopicAliasMaximum(topicAliasMaximum: Int16) {
        this.topicAliasMaximum = MqSetData(true, topicAliasMaximum)
    }

    public func setRequestResponseInfo(requestResponseInfo: Bool) {
        this.requestResponseInfo = MqSetData(true, requestResponseInfo)
    }

    public func setRequestProblemInfo(requestProblemInfo: Bool) {
        this.requestProblemInfo = MqSetData(true, requestProblemInfo)
    }

    public func setAuthenticationMethod(authenticationMethod: String) {
        this.authenticationMethod = MqSetData(true, authenticationMethod)
    }

    public func setAuthenticationData(authenticationData: Array<UInt8>) {
        this.authenticationData = MqSetData(true, authenticationData)
    }

    public func setUserProperties(userProperties: ArrayList<UserProperty>) {
        this.userProperties = MqSetData(true, userProperties)
    }

    public func setReceiveMaximum(receiveMaximum: Int16) {
        this.receiveMaximum = MqSetData(true, receiveMaximum)
    }

    public func setMaximumQoS(maximumQoS: UInt8) {
        this.maximumQoS = MqSetData(true, maximumQoS)
    }

    public func setRetainAvailable(retainAvailable: Bool) {
        this.retainAvailable = MqSetData(true, retainAvailable)
    }

    public func setAssignedClientIdentifier(assignedClientIdentifier: String) {
        this.assignedClientIdentifier = MqSetData(true, assignedClientIdentifier)
    }

    public func setReasonString(reasonString: String) {
        this.reasonString = MqSetData(true, reasonString)
    }

    public func setWildcardSubscriptionsAvailable(wildcardSubscriptionsAvailable: Bool) {
        this.wildcardSubscriptionsAvailable = MqSetData(true, wildcardSubscriptionsAvailable)
    }

    public func setSubscriptionIdentifiersAvailable(subscriptionIdentifiersAvailable: Bool) {
        this.subscriptionIdentifiersAvailable = MqSetData(true, subscriptionIdentifiersAvailable)
    }

    public func setSharedSubscriptionAvailable(sharedSubscriptionAvailable: Bool) {
        this.sharedSubscriptionAvailable = MqSetData(true, sharedSubscriptionAvailable)
    }

    public func setServerKeepAlive(serverKeepAlive: Int16) {
        this.serverKeepAlive = MqSetData(true, serverKeepAlive)
    }

    public func setResponseInfo(responseInfo: String) {
        this.responseInfo = MqSetData(true, responseInfo)
    }

    public func setServerReference(serverReference: String) {
        this.serverReference = MqSetData(true, serverReference)
    }

    public func setSubscriptionIdentifier(subscriptionIdentifier: Int64) {
        this.subscribeSubscriptionIdentifier = MqSetData(true, subscriptionIdentifier)
    }

    public func encodeProperties(): ArrayList<UInt8> {
        let propertieBuf = ArrayList<UInt8>()

        // Payload Format Indicator
        if (payloadFormat.isSet && validProperties.contains(PAYLOAD_FORMAT_INDICATOR_IDENTIFIER)) {
            propertieBuf.add(PAYLOAD_FORMAT_INDICATOR_IDENTIFIER)
            propertieBuf.add(0x01)
        }

        // Message Expiry Interval
        if (messageExpiryInterval.isSet && validProperties.contains(MESSAGE_EXPIRY_INTERVAL_IDENTIFIER)) {
            propertieBuf.add(MESSAGE_EXPIRY_INTERVAL_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(messageExpiryInterval.value))
        }

        // Content Type
        if (contentType.isSet && validProperties.contains(CONTENT_TYPE_IDENTIFIER)) {
            propertieBuf.add(CONTENT_TYPE_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(contentType.value.size())))
            propertieBuf.addAll(contentType.value.toUtf8Array())
        }

        // Response Topic
        /* if (responseTopic != null && validProperties.contains(RESPONSE_TOPIC_IDENTIFIER)) {
                                                                                                                                        				propertieBuf.add(RESPONSE_TOPIC_IDENTIFIER);
                                                                                                                                        				//MqttDataTypes.encodeUTF8(outputStream, responseTopic);
                                                                                                                                        			} */
        
        // Correlation Data
        /* if (correlationData != null && validProperties.contains(CORRELATION_DATA_IDENTIFIER)) {
                                                                                                                                        				propertieBuf.add(CORRELATION_DATA_IDENTIFIER);
                                                                                                                                        				//outputStream.writeShort(correlationData.length);
                                                                                                                                        				propertieBuf.add(correlationData);
                                                                                                                                        			} */
        
        // Subscription Identifier
        /* if (!publishSubscriptionIdentifiers.isEmpty() && validProperties.contains(SUBSCRIPTION_IDENTIFIER_MULTI)) {
                                                                                                                                        				for (Integer subscriptionIdentifier : publishSubscriptionIdentifiers) {
                                                                                                                                        					propertieBuf.add(SUBSCRIPTION_IDENTIFIER);
                                                                                                                                        					propertieBuf.add(MqttDataTypes.encodeVariableByteInteger(subscriptionIdentifier));
                                                                                                                                        				}
                                                                                                                                        			}*/
        if (subscribeSubscriptionIdentifier.isSet && validProperties.contains(SUBSCRIPTION_IDENTIFIER_SINGLE)) {
            propertieBuf.add(SUBSCRIPTION_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.generateVarLengthBuf(subscribeSubscriptionIdentifier.value))
        }

        // Session Expiry Interval
        if (sessionExpiryInterval.isSet && validProperties.contains(SESSION_EXPIRY_INTERVAL_IDENTIFIER)) {
            propertieBuf.add(SESSION_EXPIRY_INTERVAL_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(sessionExpiryInterval.value))
        }

        // Assigned Client Identifier
        if (assignedClientIdentifier.isSet && validProperties.contains(ASSIGNED_CLIENT_IDENTIFIER_IDENTIFIER)) {
            propertieBuf.add(ASSIGNED_CLIENT_IDENTIFIER_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(assignedClientIdentifier.value.size())))
            propertieBuf.addAll(assignedClientIdentifier.value.toUtf8Array())
        }

        // Server Keep Alive
        if (serverKeepAlive.isSet && validProperties.contains(SERVER_KEEP_ALIVE_IDENTIFIER)) {
            propertieBuf.add(SERVER_KEEP_ALIVE_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(serverKeepAlive.value))
        }

        // Auth Method
        if (authenticationMethod.isSet && validProperties.contains(AUTH_METHOD_IDENTIFIER)) {
            propertieBuf.add(AUTH_METHOD_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(authenticationMethod.value.size())))
            propertieBuf.addAll(authenticationMethod.value.toUtf8Array())
        }

        // Auth Data
        if (authenticationData.isSet && validProperties.contains(AUTH_DATA_IDENTIFIER)) {
            propertieBuf.add(AUTH_DATA_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(authenticationData.value.size())))
            propertieBuf.addAll(authenticationData.value)
        }

        // Request Problem Info
        if (requestProblemInfo.isSet && validProperties.contains(REQUEST_PROBLEM_INFO_IDENTIFIER)) {
            propertieBuf.add(REQUEST_PROBLEM_INFO_IDENTIFIER)
            propertieBuf.add(
                if (requestProblemInfo.value) {
                    1
                } else {
                    0
                }
            )
        }

        // Will Delay Interval
        if (willDelayInterval.isSet && validProperties.contains(WILL_DELAY_INTERVAL_IDENTIFIER)) {
            propertieBuf.add(WILL_DELAY_INTERVAL_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(willDelayInterval.value))
        }

        // Request Response Info
        if (requestResponseInfo.isSet && validProperties.contains(REQUEST_RESPONSE_INFO_IDENTIFIER)) {
            propertieBuf.add(REQUEST_RESPONSE_INFO_IDENTIFIER)
            propertieBuf.add(
                if (requestResponseInfo.value) {
                    1
                } else {
                    0
                }
            )
        }

        // Response Info
        if (responseInfo.isSet && validProperties.contains(RESPONSE_INFO_IDENTIFIER)) {
            propertieBuf.add(RESPONSE_INFO_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(responseInfo.value.size())))
            propertieBuf.addAll(responseInfo.value.toUtf8Array())
        }

        // Server Reference
        if (serverReference.isSet && validProperties.contains(SERVER_REFERENCE_IDENTIFIER)) {
            propertieBuf.add(SERVER_REFERENCE_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(serverReference.value.size())))
            propertieBuf.addAll(serverReference.value.toUtf8Array())
        }

        // Reason String
        if (reasonString.isSet && validProperties.contains(REASON_STRING_IDENTIFIER)) {
            propertieBuf.add(REASON_STRING_IDENTIFIER);
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(reasonString.value.size())))
            propertieBuf.addAll(reasonString.value.toUtf8Array())
        }

        // Receive Maximum
        if (receiveMaximum.isSet && validProperties.contains(RECEIVE_MAXIMUM_IDENTIFIER)) {
            propertieBuf.add(RECEIVE_MAXIMUM_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(receiveMaximum.value))
        }

        // Topic Alias Maximum
        if (topicAliasMaximum.isSet && validProperties.contains(TOPIC_ALIAS_MAXIMUM_IDENTIFIER)) {
            propertieBuf.add(TOPIC_ALIAS_MAXIMUM_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(topicAliasMaximum.value))
        }

        // Topic Alias
        if (topicAlias.isSet && validProperties.contains(TOPIC_ALIAS_IDENTIFIER)) {
            propertieBuf.add(TOPIC_ALIAS_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(topicAlias.value))
        }

        // Maximum QoS
        if (maximumQoS.isSet && validProperties.contains(MAXIMUM_QOS_IDENTIFIER)) {
            propertieBuf.add(MAXIMUM_QOS_IDENTIFIER)
            propertieBuf.add(maximumQoS.value)
        }

        // Retain Available
        if (retainAvailable.isSet && validProperties.contains(RETAIN_AVAILABLE_IDENTIFIER)) {
            propertieBuf.add(RETAIN_AVAILABLE_IDENTIFIER)
            propertieBuf.add(
                if (retainAvailable.value) {
                    1
                } else {
                    0
                }
            )
        }

        // User Defined Properties
        if (userProperties.isSet && !userProperties.value.isEmpty() && validProperties.contains(
            USER_DEFINED_PAIR_IDENTIFIER)) {
            for (property in userProperties.value) {
                propertieBuf.add(USER_DEFINED_PAIR_IDENTIFIER)
                propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(property.key.size())))
                propertieBuf.addAll(property.key.toUtf8Array())
                propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(property.value.size())))
                propertieBuf.addAll(property.value.toUtf8Array())
            }
        }

        // Maximum Packet Size
        if (maximumPacketSize.isSet && validProperties.contains(MAXIMUM_PACKET_SIZE_IDENTIFIER)) {
            propertieBuf.add(MAXIMUM_PACKET_SIZE_IDENTIFIER);
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(maximumPacketSize.value))
        }

        // Wildcard Subscription Available flag
        if (wildcardSubscriptionsAvailable.isSet && validProperties.contains(WILDCARD_SUB_AVAILABLE_IDENTIFIER)) {
            propertieBuf.add(WILDCARD_SUB_AVAILABLE_IDENTIFIER)
            propertieBuf.add(
                if (wildcardSubscriptionsAvailable.value) {
                    1
                } else {
                    0
                }
            )
        }

        // Subscription Identifiers Available flag
        if (subscriptionIdentifiersAvailable.isSet && validProperties.contains(SUBSCRIPTION_AVAILABLE_IDENTIFIER)) {
            propertieBuf.add(SUBSCRIPTION_AVAILABLE_IDENTIFIER)
            propertieBuf.add(
                if (subscriptionIdentifiersAvailable.value) {
                    1
                } else {
                    0
                }
            )
        }

        // Shared Subscription Available flag
        if (sharedSubscriptionAvailable.isSet && validProperties.contains(SHARED_SUBSCRIPTION_AVAILABLE_IDENTIFIER)) {
            propertieBuf.add(SHARED_SUBSCRIPTION_AVAILABLE_IDENTIFIER)
            propertieBuf.add(
                if (sharedSubscriptionAvailable.value) {
                    1
                } else {
                    0
                }
            )
        }
        let buf = ArrayList<UInt8>()
        buf.addAll(MqttDataUtils.generateVarLengthBuf(propertieBuf.size()))
        buf.addAll(propertieBuf)
        return buf
    }

    public func parseProperties(buf: ArrayList<UInt8>) {
        //println("willBuf hex: ${toHexString(Array<UInt8>(buf))}")
        let length = MqttDataUtils.readVarByteLength(buf)
        //println("length: ${length}")
        if (length > 0) {
            let propertiesBuf = ArrayList<UInt8>()
            for (i in 0..length) {
                propertiesBuf.add(MqttDataUtils.readByte(buf))
            }
        }
    }
}