/**
 * Created on 015 25/10/15
 */
package mqtt_hybrid

import ohos.ark_interop_macro.Interop

/**
@Interop[ArkTS]
public interface MqttPersistable {
    func getHeaderBytes(): Array<Byte>
    func getHeaderLength(): Int64
    func getHeaderOffset(): Int64
    func getPayloadBytes(): Array<Byte>
    func getPayloadLength(): Int64
    func getPayloadOffset(): Int64
}

class MqttPersistable_ets2cj <: MqttPersistable_cj {
    MqttPersistable_ets2cj(let data: MqttPersistable) {}
    public func getHeaderBytes(): Array<Byte> {
        data.getHeaderBytes()
    }
    public func getHeaderLength(): Int64 {
        data.getHeaderLength()
    }
    public func getHeaderOffset(): Int64 {
        data.getHeaderOffset()
    }
    public func getPayloadBytes(): Array<Byte> {
        data.getPayloadBytes()
    }
    public func getPayloadLength(): Int64 {
        data.getPayloadLength()
    }
    public func getPayloadOffset(): Int64 {
        data.getPayloadOffset()
    }
}

@Interop[ArkTS]
public class MqttPersistable_cj2ets <: MqttPersistable {
    var data: MqttPersistable_cj = unsafe { zeroValue() }
    @Interop[ArkTS, Invisible]
    public init(data: MqttPersistable_cj) {
        this.data = data
    }
    public init() {}
    public func getHeaderBytes(): Array<Byte> {
        data.getHeaderBytes()
    }
    public func getHeaderLength(): Int64 {
        data.getHeaderLength()
    }
    public func getHeaderOffset(): Int64 {
        data.getHeaderOffset()
    }
    public func getPayloadBytes(): Array<Byte> {
        data.getPayloadBytes()
    }
    public func getPayloadLength(): Int64 {
        data.getPayloadLength()
    }
    public func getPayloadOffset(): Int64 {
        data.getPayloadOffset()
    }
}
 */
public interface MqttPersistable <: JSInteropType<MqttPersistable> {
    func getHeaderBytes(): Array<Byte>
    func getHeaderLength(): Int64
    func getHeaderOffset(): Int64
    func getPayloadBytes(): Array<Byte>
    func getPayloadLength(): Int64
    func getPayloadOffset(): Int64
    static func fromJSValue(context: JSContext, input: JSValue): MqttPersistable {
        MqttPersistable_ArkTS_Interop_Identifier.fromJSValue(context, input)
    }
    static func toArkTsType(): String {
        "interface"
    }
}

public class MqttPersistable_ArkTS_Interop_Identifier <: MqttPersistable & JSInteropType<MqttPersistable_ArkTS_Interop_Identifier> {
    protected let context_: JSContext
    protected let hostObj: JSObject
    init(context: JSContext, obj: JSObject) {
        this.context_ = context
        this.hostObj = obj
    }
    public func toJSValue(context: JSContext): JSValue {
        hostObj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue): MqttPersistable_ArkTS_Interop_Identifier {
        return MqttPersistable_ArkTS_Interop_Identifier(context, input.asObject(context))
    }
    public static func toArkTsType(): String {
        "interface"
    }
    public func getHeaderBytes(): Array<Byte> {
        let fn = this.hostObj["getHeaderBytes"].asFunction(context_)
        let RET = fn.call([])
        Array<Byte>.fromJSValue(context_, RET)
    }
    public func getHeaderLength(): Int64 {
        let fn = this.hostObj["getHeaderLength"].asFunction(context_)
        let RET = fn.call([])
        Int64.fromJSValue(context_, RET)
    }
    public func getHeaderOffset(): Int64 {
        let fn = this.hostObj["getHeaderOffset"].asFunction(context_)
        let RET = fn.call([])
        Int64.fromJSValue(context_, RET)
    }
    public func getPayloadBytes(): Array<Byte> {
        let fn = this.hostObj["getPayloadBytes"].asFunction(context_)
        let RET = fn.call([])
        Array<Byte>.fromJSValue(context_, RET)
    }
    public func getPayloadLength(): Int64 {
        let fn = this.hostObj["getPayloadLength"].asFunction(context_)
        let RET = fn.call([])
        Int64.fromJSValue(context_, RET)
    }
    public func getPayloadOffset(): Int64 {
        let fn = this.hostObj["getPayloadOffset"].asFunction(context_)
        let RET = fn.call([])
        Int64.fromJSValue(context_, RET)
    }
}

class MqttPersistable_ets2cj <: MqttPersistable_cj {
    MqttPersistable_ets2cj(let data: MqttPersistable) {}
    public func getHeaderBytes(): Array<Byte> {
        data.getHeaderBytes()
    }
    public func getHeaderLength(): Int64 {
        data.getHeaderLength()
    }
    public func getHeaderOffset(): Int64 {
        data.getHeaderOffset()
    }
    public func getPayloadBytes(): Array<Byte> {
        data.getPayloadBytes()
    }
    public func getPayloadLength(): Int64 {
        data.getPayloadLength()
    }
    public func getPayloadOffset(): Int64 {
        data.getPayloadOffset()
    }
}

class MqttPersistable_cj2ets <: SharedObject & JSInteropType<MqttPersistable_cj2ets> & MqttPersistable {
    static init() {
        JSModule.registerClass("MqttPersistable_cj2ets") {
            context =>
                let clazz = context.clazz(jsConstructor)
                clazz.addMethod("getHeaderBytes", context.function(getHeaderBytes_ArkTS_Interop_Identifier))
                clazz.addMethod("getHeaderLength", context.function(getHeaderLength_ArkTS_Interop_Identifier))
                clazz.addMethod("getHeaderOffset", context.function(getHeaderOffset_ArkTS_Interop_Identifier))
                clazz.addMethod("getPayloadBytes", context.function(getPayloadBytes_ArkTS_Interop_Identifier))
                clazz.addMethod("getPayloadLength", context.function(getPayloadLength_ArkTS_Interop_Identifier))
                clazz.addMethod("getPayloadOffset", context.function(getPayloadOffset_ArkTS_Interop_Identifier))
                return clazz
        }
    }
    public init() {
    }
    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
        JSCurrentJSContext.set(context)
        let clazz = MqttPersistable_cj2ets()
        JSCurrentJSContext.unset()
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = context.external(clazz)
        thisObject.attachCJObject(jsExternal)
        return thisObject.toJSValue()
    }
    public func getHeaderBytes(): Array<Byte> {
        data.getHeaderBytes()
    }
    public func getHeaderLength(): Int64 {
        data.getHeaderLength()
    }
    public func getHeaderOffset(): Int64 {
        data.getHeaderOffset()
    }
    public func getPayloadBytes(): Array<Byte> {
        data.getPayloadBytes()
    }
    public func getPayloadLength(): Int64 {
        data.getPayloadLength()
    }
    public func getPayloadOffset(): Int64 {
        data.getPayloadOffset()
    }
    public static func getHeaderBytes_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getHeaderBytes()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getHeaderLength_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getHeaderLength()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getHeaderOffset_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getHeaderOffset()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getPayloadBytes_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getPayloadBytes()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getPayloadLength_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getPayloadLength()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func getPayloadOffset_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.getPayloadOffset()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public func toJSValue(context: JSContext): JSValue {
        let ext = context.external(this)
        let obj = context.object()
        obj["getHeaderBytes"] = context.function(getHeaderBytes_ArkTS_Interop_Identifier).toJSValue()
        obj["getHeaderLength"] = context.function(getHeaderLength_ArkTS_Interop_Identifier).toJSValue()
        obj["getHeaderOffset"] = context.function(getHeaderOffset_ArkTS_Interop_Identifier).toJSValue()
        obj["getPayloadBytes"] = context.function(getPayloadBytes_ArkTS_Interop_Identifier).toJSValue()
        obj["getPayloadLength"] = context.function(getPayloadLength_ArkTS_Interop_Identifier).toJSValue()
        obj["getPayloadOffset"] = context.function(getPayloadOffset_ArkTS_Interop_Identifier).toJSValue()
        obj.attachCJObject(ext)
        obj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue) {
        let jsObj = input.asObject(context)
        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
        let obj = jsExt.cast<MqttPersistable_cj2ets>() ?? throw Exception("class: get clazz failed.")
        return obj
    }
    public static func toArkTsType(): String {
        "class"
    }
    var data: MqttPersistable_cj = unsafe {
        zeroValue()
    }
    public init(data: MqttPersistable_cj) {
        this.data = data
    }
}
