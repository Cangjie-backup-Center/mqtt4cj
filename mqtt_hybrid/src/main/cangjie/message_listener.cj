/**
 * Created on 015 25/10/15
 */
package mqtt_hybrid

import ohos.ark_interop_macro.Interop
import ohos.hilog.Hilog
import mqtt4cj.mqttv3.getStackTrace
/**
@Interop[ArkTS]
public interface IMqttMessageListener {
    func messageArrived(topic: String, message: MqttMessage): Unit
}
@Interop[ArkTS]
public class MqttMessage {
    var data: MqttMessage_cj = unsafe { zeroValue() }
    public init() {}
    public func getPayload(): Array<Byte> {
        data.getPayload()
    }
    public func clearPayload(): Unit {
        data.clearPayload()
    }
    public func setPayload(payload: Array<Byte>): Unit {
        data.setPayload(payload)
    }
    public func isRetained(): Bool {
        data.isRetained()
    }
    public func setRetained(retained: Bool): Unit {
        data.setRetained(retained)
    }
    public func getQos(): Int64 {
        data.getQos()
    }
    public func setQos(qos: Int64): Unit {
        data.setQos(qos)
    }
    public func toString(): String {
        data.toString()
    }
    public func isDuplicate(): Bool {
        data.isDuplicate()
    }
    public func setId(messageId: Int64): Unit {
        data.setId(messageId)
    }
    public func getId(): Int64 {
        data.getId()
    }
}
 */
public interface IMqttMessageListener <: JSInteropType<IMqttMessageListener> {
    func messageArrived(topic: String, message: Option<MqttMessage>): Unit
    static func fromJSValue(context: JSContext, input: JSValue): IMqttMessageListener {
        IMqttMessageListener_ArkTS_Interop_Identifier.fromJSValue(context, input)
    }
    static func toArkTsType(): String {
        "interface"
    }
}

public class IMqttMessageListener_ArkTS_Interop_Identifier <: IMqttMessageListener & JSInteropType<IMqttMessageListener_ArkTS_Interop_Identifier> & IMqttMessageListener_cj {
    protected let context_: JSContext
    protected let hostObj: JSObject
    init(context: JSContext, obj: JSObject) {
        this.context_ = context
        this.hostObj = obj
    }
    public func toJSValue(context: JSContext): JSValue {
        hostObj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue): IMqttMessageListener_ArkTS_Interop_Identifier {
        return IMqttMessageListener_ArkTS_Interop_Identifier(context, input.asObject(context))
    }
    public static func toArkTsType(): String {
        "interface"
    }
    public func messageArrived(topic: String, message: Option<MqttMessage>): Unit {
        context_.postJSTask {
            => try {
                let a = this.hostObj["messageArrived"]
                let fn = a.asFunction(context_)
                let arg1760518674741104500 = topic.toJSValue(context_)
                let arg1760518674741119700 = message.toJSValue(context_)
                let RET = fn.call([arg1760518674741104500, arg1760518674741119700], thisArg: this.hostObj.toJSValue())
                Unit.fromJSValue(context_, RET)
            } catch (e: Exception) {
                Hilog.error(0, '', getStackTrace(e))
            }
        }
    }
    public func messageArrived(topic: String, message: MqttMessage_cj): Unit {
        messageArrived(topic, None /*TODO*/ )
    }
}

class IMqttMessageListener_ets2cj <: IMqttMessageListener_cj {
    IMqttMessageListener_ets2cj(let data: IMqttMessageListener) {}
    public func messageArrived(topic: String, message: MqttMessage_cj): Unit {
        data.messageArrived(topic, None /*TODO*/ )
    }
}

public class MqttMessage <: SharedObject & JSInteropType<MqttMessage> {
    static init() {
        JSModule.registerClass("MqttMessage") {
            context =>
                let clazz = context.clazz(jsConstructor)
                clazz.addMethod("getPayload", context.function(getPayload_ArkTS_Interop_Identifier))
                clazz.addMethod("clearPayload", context.function(clearPayload_ArkTS_Interop_Identifier))
                clazz.addMethod("setPayload", context.function(setPayload_ArkTS_Interop_Identifier))
                clazz.addMethod("isRetained", context.function(isRetained_ArkTS_Interop_Identifier))
                clazz.addMethod("setRetained", context.function(setRetained_ArkTS_Interop_Identifier))
                clazz.addMethod("getQos", context.function(getQos_ArkTS_Interop_Identifier))
                clazz.addMethod("setQos", context.function(setQos_ArkTS_Interop_Identifier))
                clazz.addMethod("toString", context.function(toString_ArkTS_Interop_Identifier))
                clazz.addMethod("isDuplicate", context.function(isDuplicate_ArkTS_Interop_Identifier))
                clazz.addMethod("setId", context.function(setId_ArkTS_Interop_Identifier))
                clazz.addMethod("getId", context.function(getId_ArkTS_Interop_Identifier))
                return clazz
        }
    }
    init() {
    }
    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
        JSCurrentJSContext.set(context)
        let clazz = MqttMessage()
        JSCurrentJSContext.unset()
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = context.external(clazz)
        thisObject.attachCJObject(jsExternal)
        return thisObject.toJSValue()
    }
    public func getPayload(): Array<Byte> {
        data.getPayload()
    }
    public func clearPayload(): Unit {
        data.clearPayload()
    }
    public func setPayload(payload: Array<Byte>): Unit {
        data.setPayload(payload)
    }
    public func isRetained(): Bool {
        data.isRetained()
    }
    public func setRetained(retained: Bool): Unit {
        data.setRetained(retained)
    }
    public func getQos(): Int64 {
        data.getQos()
    }
    public func setQos(qos: Int64): Unit {
        data.setQos(qos)
    }
    public func toString(): String {
        data.toString()
    }
    public func isDuplicate(): Bool {
        data.isDuplicate()
    }
    public func setId(messageId: Int64): Unit {
        data.setId(messageId)
    }
    public func getId(): Int64 {
        data.getId()
    }
    public static func getPayload_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getPayload()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func clearPayload_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.clearPayload()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func setPayload_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        let arg1760518674747415300 = Array<Byte>.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.setPayload(arg1760518674747415300)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func isRetained_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.isRetained()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func setRetained_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        let arg1760518674747952400 = Bool.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.setRetained(arg1760518674747952400)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getQos_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getQos()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func setQos_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        let arg1760518674748368300 = Int64.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.setQos(arg1760518674748368300)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func toString_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.toString()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func isDuplicate_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.isDuplicate()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func setId_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        let arg1760518674748915900 = Int64.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.setId(arg1760518674748915900)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getId_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getId()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public func toJSValue(context: JSContext): JSValue {
        let ext = context.external(this)
        let obj = context.object()
        obj["getPayload"] = context.function(getPayload_ArkTS_Interop_Identifier).toJSValue()
        obj["clearPayload"] = context.function(clearPayload_ArkTS_Interop_Identifier).toJSValue()
        obj["setPayload"] = context.function(setPayload_ArkTS_Interop_Identifier).toJSValue()
        obj["isRetained"] = context.function(isRetained_ArkTS_Interop_Identifier).toJSValue()
        obj["setRetained"] = context.function(setRetained_ArkTS_Interop_Identifier).toJSValue()
        obj["getQos"] = context.function(getQos_ArkTS_Interop_Identifier).toJSValue()
        obj["setQos"] = context.function(setQos_ArkTS_Interop_Identifier).toJSValue()
        obj["toString"] = context.function(toString_ArkTS_Interop_Identifier).toJSValue()
        obj["isDuplicate"] = context.function(isDuplicate_ArkTS_Interop_Identifier).toJSValue()
        obj["setId"] = context.function(setId_ArkTS_Interop_Identifier).toJSValue()
        obj["getId"] = context.function(getId_ArkTS_Interop_Identifier).toJSValue()
        obj.attachCJObject(ext)
        obj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue) {
        let jsObj = input.asObject(context)
        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
        let obj = jsExt.cast<MqttMessage>() ?? throw Exception("class: get clazz failed.")
        return obj
    }
    public static func toArkTsType(): String {
        "class"
    }
    var data: MqttMessage_cj = unsafe {
        zeroValue()
    }
}
