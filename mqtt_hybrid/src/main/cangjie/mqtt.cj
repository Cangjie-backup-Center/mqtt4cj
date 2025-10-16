package mqtt_hybrid

import ohos.ark_interop_macro.*
internal import mqtt4cj.mqttv3.IMqttMessageListener as IMqttMessageListener_cj
internal import mqtt4cj.mqttv3.MemoryPersistence as MemoryPersistence_cj
internal import mqtt4cj.mqttv3.MqttClient as MqttClient_cj
internal import mqtt4cj.mqttv3.MqttClientPersistence as MqttClientPersistence_cj
internal import mqtt4cj.mqttv3.MqttConnectOptions as MqttConnectOptions_cj
internal import mqtt4cj.mqttv3.MqttDefaultFilePersistence as MqttDefaultFilePersistence_cj
internal import mqtt4cj.mqttv3.MqttMessage as MqttMessage_cj
internal import mqtt4cj.mqttv3.MqttPersistable as MqttPersistable_cj
internal import std.collection.*
import ohos.hilog.Hilog

/**
@Interop[ArkTS]
public class MqttConnectOptions {
    public init() {
    }
    let data = MqttConnectOptions_cj()
    public func setMaxInflight(maxInflight: Int64): Unit {
        data.setMaxInflight(maxInflight)
    }
}

@Interop[ArkTS]
public class MqttClient {
    let data: MqttClient_cj
    public init(serverURI: String, clientId: String, persistence: MqttClientPersistence) {
        data = MqttClient_cj(serverURI, clientId, MqttClientPersistence_ets2cj(persistence))
    }
    public func connect(options: MqttConnectOptions): Unit {
        data.connect(options.data)
    }
}
 */
public class MqttConnectOptions <: SharedObject & JSInteropType<MqttConnectOptions> {
    static init() {
        JSModule.registerClass("MqttConnectOptions") {
            context =>
                let clazz = context.clazz(jsConstructor)
                clazz.addMethod("setMaxInflight", context.function(setMaxInflight_ArkTS_Interop_Identifier))
                return clazz
        }
    }
    public init() {
    }
    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
        JSCurrentJSContext.set(context)
        let clazz = MqttConnectOptions()
        JSCurrentJSContext.unset()
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = context.external(clazz)
        thisObject.attachCJObject(jsExternal)
        return thisObject.toJSValue()
    }
    public func setMaxInflight(maxInflight: Int64): Unit {
        data.setMaxInflight(maxInflight)
    }
    public static func setMaxInflight_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttConnectOptions>() ?? throw Exception("class: get clazz failed.")
        let arg1760511069694100900 = Int64.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.setMaxInflight(arg1760511069694100900)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public func toJSValue(context: JSContext): JSValue {
        let ext = context.external(this)
        let obj = context.object()
        obj["setMaxInflight"] = context.function(setMaxInflight_ArkTS_Interop_Identifier).toJSValue()
        obj.attachCJObject(ext)
        obj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue) {
        let jsObj = input.asObject(context)
        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
        let obj = jsExt.cast<MqttConnectOptions>() ?? throw Exception("class: get clazz failed.")
        return obj
    }
    public static func toArkTsType(): String {
        "class"
    }
    let data = MqttConnectOptions_cj()
}

public class MqttClient <: SharedObject & JSInteropType<MqttClient> {
    static init() {
        JSModule.registerClass("MqttClient") {
            context =>
                let clazz = context.clazz(jsConstructor)
                clazz.addMethod("connect", context.function(connect_ArkTS_Interop_Identifier))
                clazz.addMethod("subscribe", context.function(subscribe_ArkTS_Interop_Identifier))
                clazz.addMethod("publish", context.function(publish_ArkTS_Interop_Identifier))
                clazz.addMethod("disconnectForcibly", context.function(disconnectForcibly_ArkTS_Interop_Identifier))
                return clazz
        }
    }
    public init(serverURI: String, clientId: String, persistence: Option<String>) {
        let p: MqttClientPersistence_cj = if (let Some(s) <- persistence) {
            MqttDefaultFilePersistence_cj(s)
        } else {
            MemoryPersistence_cj()
        }
        data = MqttClient_cj(serverURI, clientId, p)
    }
    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
        let arg1760511069698256400 = String.fromJSValue(context, callInfo[0])
        let arg1760511069698282800 = String.fromJSValue(context, callInfo[1])
        let arg1760511069698319100 = Option<String>.fromJSValue(context, callInfo[2])
        JSCurrentJSContext.set(context)
        let clazz = MqttClient(arg1760511069698256400, arg1760511069698282800, arg1760511069698319100)
        JSCurrentJSContext.unset()
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = context.external(clazz)
        thisObject.attachCJObject(jsExternal)
        return thisObject.toJSValue()
    }
    public func connect(options: MqttConnectOptions): Unit {
        data.connect(options.data)
    }
    public func subscribe(topicFilter: String, qos: Int64, messageListener: ?IMqttMessageListener): Unit {
        var listener: ?IMqttMessageListener_cj = None
        if (let Some(v) <- messageListener) {
            listener = IMqttMessageListener_ets2cj(v)
        }
        data.subscribe(topicFilter, qos, listener)
    }
    public func publish(topic: String, payload: Array<Byte>, qos: Int64, retained: Bool): Unit {
        data.publish(topic, payload, qos, retained)
    }
    public func disconnectForcibly(): Unit {
        data.disconnectForcibly(Duration.millisecond)
    }
    public static func connect_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttClient>() ?? throw Exception("class: get clazz failed.")
        let arg1760511069698485400 = MqttConnectOptions.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.connect(arg1760511069698485400)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func subscribe_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttClient>() ?? throw Exception("class: get clazz failed.")
        let arg0 = String.fromJSValue(context, callInfo[0])
        let arg1 = Int64.fromJSValue(context, callInfo[1])
        let arg2 = Option<IMqttMessageListener>.fromJSValue(context, callInfo[2])
        JSCurrentJSContext.set(context)
        let RET = clazz.subscribe(arg0, arg1, arg2)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func publish_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttClient>() ?? throw Exception("class: get clazz failed.")
        let arg0 = String.fromJSValue(context, callInfo[0])
        let arg1 = Array<Byte>.fromJSValue(context, callInfo[1])
        let arg2 = Int64.fromJSValue(context, callInfo[2])
        let arg3 = Bool.fromJSValue(context, callInfo[3])
        JSCurrentJSContext.set(context)
        let RET = clazz.publish(arg0, arg1, arg2, arg3)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func disconnectForcibly_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttClient>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.disconnectForcibly()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public func toJSValue(context: JSContext): JSValue {
        let ext = context.external(this)
        let obj = context.object()
        obj["connect"] = context.function(connect_ArkTS_Interop_Identifier).toJSValue()
        obj["subscribe"] = context.function(subscribe_ArkTS_Interop_Identifier).toJSValue()
        obj["publish"] = context.function(publish_ArkTS_Interop_Identifier).toJSValue()
        obj["disconnectForcibly"] = context.function(disconnectForcibly_ArkTS_Interop_Identifier).toJSValue()
        obj.attachCJObject(ext)
        obj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue) {
        let jsObj = input.asObject(context)
        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
        let obj = jsExt.cast<MqttClient>() ?? throw Exception("class: get clazz failed.")
        return obj
    }
    public static func toArkTsType(): String {
        "class"
    }
    let data: MqttClient_cj
}
