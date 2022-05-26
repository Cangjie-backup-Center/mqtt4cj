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
    private var payloadFormat: MqPropData<Bool> = MqPropData(false)
    private var requestProblemInfo: MqPropData<Bool> = MqPropData(false)
    private var requestResponseInfo: MqPropData<Bool> = MqPropData(false)
    private var maximumQoS: MqPropData<UInt8> = MqPropData(0)
    private var retainAvailable: MqPropData<Bool> = MqPropData(false)
    private var wildcardSubscriptionsAvailable: MqPropData<Bool> = MqPropData(false)
    private var subscriptionIdentifiersAvailable: MqPropData<Bool> = MqPropData(false)
    private var sharedSubscriptionAvailable: MqPropData<Bool> = MqPropData(false)

    // Two Byte Integer
    private var serverKeepAlive: MqPropData<Int16> = MqPropData(0)
    private var receiveMaximum: MqPropData<Int16> = MqPropData(0)
    private var topicAliasMaximum: MqPropData<Int16> = MqPropData(0)
    private var topicAlias: MqPropData<Int16> = MqPropData(0)

    // Four Byte Integer
    private var messageExpiryInterval: MqPropData<Int32> = MqPropData(0)
    private var sessionExpiryInterval: MqPropData<Int32> = MqPropData(0)
    private var willDelayInterval: MqPropData<Int32> = MqPropData(0)
    private var maximumPacketSize: MqPropData<Int32> = MqPropData(0)

    // UTF-8 encoded String
    private var contentType: MqPropData<String> = MqPropData("")
    private var responseTopic: MqPropData<String> = MqPropData("")
    private var assignedClientIdentifier: MqPropData<String> = MqPropData("")
    private var authenticationMethod: MqPropData<String> = MqPropData("")
    private var responseInfo: MqPropData<String> = MqPropData("")
    private var serverReference: MqPropData<String> = MqPropData("")
    private var reasonString: MqPropData<String> = MqPropData("")

    // Binary Data
    private var correlationData: MqPropData<Array<UInt8>> = MqPropData(Array<UInt8>())
    private var authenticationData: MqPropData<Array<UInt8>> = MqPropData(Array<UInt8>())

    private var subscribeSubscriptionIdentifier: MqPropData<Int64> = MqPropData(0)

    private var userProperties: MqPropData<ArrayList<UserProperty>> = MqPropData(ArrayList<UserProperty>())

    public init() {}

    public init(validProperties: Array<UInt8>) {
        this.validProperties = validProperties
    }

    public func setValidProperties(validProperties: Array<UInt8>) {
        this.validProperties = validProperties
    }

    public func setSessionExpiryInterval(sessionExpiryInterval: Int32) {
        this.sessionExpiryInterval = MqPropData(true, sessionExpiryInterval)
    }

    public func setMaximumPacketSize(maximumPacketSize: Int32) {
        this.maximumPacketSize = MqPropData(true, maximumPacketSize)
    }

    public func setTopicAliasMaximum(topicAliasMaximum: Int16) {
        this.topicAliasMaximum = MqPropData(true, topicAliasMaximum)
    }

    public func setRequestResponseInfo(requestResponseInfo: Bool) {
        this.requestResponseInfo = MqPropData(true, requestResponseInfo)
    }

    public func setRequestProblemInfo(requestProblemInfo: Bool) {
        this.requestProblemInfo = MqPropData(true, requestProblemInfo)
    }

    public func setAuthenticationMethod(authenticationMethod: String) {
        this.authenticationMethod = MqPropData(true, authenticationMethod)
    }

    public func setAuthenticationData(authenticationData: Array<UInt8>) {
        this.authenticationData = MqPropData(true, authenticationData)
    }

    public func setUserProperties(userProperties: ArrayList<UserProperty>) {
        this.userProperties = MqPropData(true, userProperties)
    }

    public func setReceiveMaximum(receiveMaximum: Int16) {
        this.receiveMaximum = MqPropData(true, receiveMaximum)
    }

    public func setMaximumQoS(maximumQoS: UInt8) {
        this.maximumQoS = MqPropData(true, maximumQoS)
    }

    public func setRetainAvailable(retainAvailable: Bool) {
        this.retainAvailable = MqPropData(true, retainAvailable)
    }

    public func setAssignedClientIdentifier(assignedClientIdentifier: String) {
        this.assignedClientIdentifier = MqPropData(true, assignedClientIdentifier)
    }

    public func setReasonString(reasonString: String) {
        this.reasonString = MqPropData(true, reasonString)
    }

    public func setWildcardSubscriptionsAvailable(wildcardSubscriptionsAvailable: Bool) {
        this.wildcardSubscriptionsAvailable = MqPropData(true, wildcardSubscriptionsAvailable)
    }

    public func setSubscriptionIdentifiersAvailable(subscriptionIdentifiersAvailable: Bool) {
        this.subscriptionIdentifiersAvailable = MqPropData(true, subscriptionIdentifiersAvailable)
    }

    public func setSharedSubscriptionAvailable(sharedSubscriptionAvailable: Bool) {
        this.sharedSubscriptionAvailable = MqPropData(true, sharedSubscriptionAvailable)
    }

    public func setServerKeepAlive(serverKeepAlive: Int16) {
        this.serverKeepAlive = MqPropData(true, serverKeepAlive)
    }

    public func setResponseInfo(responseInfo: String) {
        this.responseInfo = MqPropData(true, responseInfo)
    }

    public func setServerReference(serverReference: String) {
        this.serverReference = MqPropData(true, serverReference)
    }

    public func setSubscriptionIdentifier(subscriptionIdentifier: Int64) {
        this.subscribeSubscriptionIdentifier = MqPropData(true, subscriptionIdentifier)
    }

    public func encodeProperties(): ArrayList<UInt8> {
        let propertieBuf = ArrayList<UInt8>()

        // Payload Format Indicator
        if (payloadFormat.isUse && validProperties.contains(PAYLOAD_FORMAT_INDICATOR_IDENTIFIER)) {
            propertieBuf.add(PAYLOAD_FORMAT_INDICATOR_IDENTIFIER)
            propertieBuf.add(0x01)
        }

        // Message Expiry Interval
        if (messageExpiryInterval.isUse && validProperties.contains(MESSAGE_EXPIRY_INTERVAL_IDENTIFIER)) {
            propertieBuf.add(MESSAGE_EXPIRY_INTERVAL_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(messageExpiryInterval.value))
        }

        // Content Type
        if (contentType.isUse && validProperties.contains(CONTENT_TYPE_IDENTIFIER)) {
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
        if (subscribeSubscriptionIdentifier.isUse && validProperties.contains(SUBSCRIPTION_IDENTIFIER_SINGLE)) {
            propertieBuf.add(SUBSCRIPTION_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.getLengthBuf(subscribeSubscriptionIdentifier.value))
        }

        // Session Expiry Interval
        if (sessionExpiryInterval.isUse && validProperties.contains(SESSION_EXPIRY_INTERVAL_IDENTIFIER)) {
            propertieBuf.add(SESSION_EXPIRY_INTERVAL_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(sessionExpiryInterval.value))
        }

        // Assigned Client Identifier
        if (assignedClientIdentifier.isUse && validProperties.contains(ASSIGNED_CLIENT_IDENTIFIER_IDENTIFIER)) {
            propertieBuf.add(ASSIGNED_CLIENT_IDENTIFIER_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(assignedClientIdentifier.value.size())))
            propertieBuf.addAll(assignedClientIdentifier.value.toUtf8Array())
        }

        // Server Keep Alive
        if (serverKeepAlive.isUse && validProperties.contains(SERVER_KEEP_ALIVE_IDENTIFIER)) {
            propertieBuf.add(SERVER_KEEP_ALIVE_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(serverKeepAlive.value))
        }

        // Auth Method
        if (authenticationMethod.isUse && validProperties.contains(AUTH_METHOD_IDENTIFIER)) {
            propertieBuf.add(AUTH_METHOD_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(authenticationMethod.value.size())))
            propertieBuf.addAll(authenticationMethod.value.toUtf8Array())
        }

        // Auth Data
        if (authenticationData.isUse && validProperties.contains(AUTH_DATA_IDENTIFIER)) {
            propertieBuf.add(AUTH_DATA_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(authenticationData.value.size())))
            propertieBuf.addAll(authenticationData.value)
        }

        // Request Problem Info
        if (requestProblemInfo.isUse && validProperties.contains(REQUEST_PROBLEM_INFO_IDENTIFIER)) {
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
        if (willDelayInterval.isUse && validProperties.contains(WILL_DELAY_INTERVAL_IDENTIFIER)) {
            propertieBuf.add(WILL_DELAY_INTERVAL_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(willDelayInterval.value))
        }

        // Request Response Info
        if (requestResponseInfo.isUse && validProperties.contains(REQUEST_RESPONSE_INFO_IDENTIFIER)) {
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
        if (responseInfo.isUse && validProperties.contains(RESPONSE_INFO_IDENTIFIER)) {
            propertieBuf.add(RESPONSE_INFO_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(responseInfo.value.size())))
            propertieBuf.addAll(responseInfo.value.toUtf8Array())
        }

        // Server Reference
        if (serverReference.isUse && validProperties.contains(SERVER_REFERENCE_IDENTIFIER)) {
            propertieBuf.add(SERVER_REFERENCE_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(serverReference.value.size())))
            propertieBuf.addAll(serverReference.value.toUtf8Array())
        }

        // Reason String
        if (reasonString.isUse && validProperties.contains(REASON_STRING_IDENTIFIER)) {
            propertieBuf.add(REASON_STRING_IDENTIFIER);
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(Int16(reasonString.value.size())))
            propertieBuf.addAll(reasonString.value.toUtf8Array())
        }

        // Receive Maximum
        if (receiveMaximum.isUse && validProperties.contains(RECEIVE_MAXIMUM_IDENTIFIER)) {
            propertieBuf.add(RECEIVE_MAXIMUM_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(receiveMaximum.value))
        }

        // Topic Alias Maximum
        if (topicAliasMaximum.isUse && validProperties.contains(TOPIC_ALIAS_MAXIMUM_IDENTIFIER)) {
            propertieBuf.add(TOPIC_ALIAS_MAXIMUM_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(topicAliasMaximum.value))
        }

        // Topic Alias
        if (topicAlias.isUse && validProperties.contains(TOPIC_ALIAS_IDENTIFIER)) {
            propertieBuf.add(TOPIC_ALIAS_IDENTIFIER)
            propertieBuf.addAll(MqttDataUtils.int16ToByteBuf(topicAlias.value))
        }

        // Maximum QoS
        if (maximumQoS.isUse && validProperties.contains(MAXIMUM_QOS_IDENTIFIER)) {
            propertieBuf.add(MAXIMUM_QOS_IDENTIFIER)
            propertieBuf.add(maximumQoS.value)
        }

        // Retain Available
        if (retainAvailable.isUse && validProperties.contains(RETAIN_AVAILABLE_IDENTIFIER)) {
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
        if (userProperties.isUse && !userProperties.value.isEmpty() && validProperties.contains(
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
        if (maximumPacketSize.isUse && validProperties.contains(MAXIMUM_PACKET_SIZE_IDENTIFIER)) {
            propertieBuf.add(MAXIMUM_PACKET_SIZE_IDENTIFIER);
            propertieBuf.addAll(MqttDataUtils.int32ToByteBuf(maximumPacketSize.value))
        }

        // Wildcard Subscription Available flag
        if (wildcardSubscriptionsAvailable.isUse && validProperties.contains(WILDCARD_SUB_AVAILABLE_IDENTIFIER)) {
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
        if (subscriptionIdentifiersAvailable.isUse && validProperties.contains(SUBSCRIPTION_AVAILABLE_IDENTIFIER)) {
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
        if (sharedSubscriptionAvailable.isUse && validProperties.contains(SHARED_SUBSCRIPTION_AVAILABLE_IDENTIFIER)) {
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
        buf.addAll(MqttDataUtils.getLengthBuf(propertieBuf.size()))
        buf.addAll(propertieBuf)
        return buf
    }

    public func parseProperties(buf: ArrayList<UInt8>) {
        let length = MqttDataUtils.readVarByteLength(buf)
        if (length > 0) {
            let propertiesBuf = ArrayList<UInt8>()
            for (i in 0..length) {
                propertiesBuf.add(buf[0])
                buf.remove(0)
            }
        }
    }
}

public record MqPropData<T> {
    public var isUse: Bool
    public var value: T

    init(value: T) {
        isUse = false
        this.value = value
    }

    init(isUse: Bool, value: T) {
        this.isUse = isUse
        this.value = value
    }
}
