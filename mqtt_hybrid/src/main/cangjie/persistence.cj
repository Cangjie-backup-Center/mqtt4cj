package mqtt_hybrid

import ohos.ark_interop_macro.Interop
import std.reflect.*
import ohos.hilog.Hilog

/**
@Interop[ArkTS]
public interface MqttClientPersistence {
    func open(clientId: String, serverURI: String): Unit
    func close(): Unit
    func put(key: String, persistable: MqttPersistable): Unit
    func get(key: String): MqttPersistable
    func remove(key: String): Unit
    func keys(): JSArrayEx<String>
    func clear(): Unit
    func containsKey(key: String): Bool
    func isClosed(): Bool
}

@Interop[ArkTS]
public class MemoryPersistence <: MqttClientPersistence {
    let data = MemoryPersistence_cj()
    public MemoryPersistence() {}
    public func open(clientId: String, serverURI: String): Unit {
        data.open(clientId, serverURI)
    }
    public func close(): Unit {
        data.close()
    }
    public func put(key: String, persistable: MqttPersistable): Unit {
        data.put(key, MqttPersistable_ets2cj(persistable))
    }
    public func get(key: String): MqttPersistable {
        MqttPersistable_cj2ets(data.get(key))
    }
    public func remove(key: String): Unit {
        data.remove(key)
    }
    public func keys(): JSArrayEx<String> {
        let arr = data.keys() |> collectArray
        JSArrayEx(arr)
    }
    public func clear(): Unit {
        data.clear()
    }
    public func containsKey(key: String): Bool {
        data.containsKey(key)
    }
    public func isClosed(): Bool {
        data.isClosed()
    }
}
//@Interop[ArkTS]
//public class MqttDefaultFilePersistence <: MqttClientPersistence {
//    let data = MqttDefaultFilePersistence_cj()
//    public MqttDefaultFilePersistence() {}
//}
 */
/**
class MqttClientPersistence_ets2cj <: MqttClientPersistence_cj {
    static func build(data: MqttClientPersistence): MqttClientPersistence_cj {
        Hilog.error(0, '', '1.1 ${TypeInfo.of(data)}')
        match (data) {
            case v: MemoryPersistence => v.data
            case v: MqttDefaultFilePersistence => v.data
            case _ => MqttClientPersistence_ets2cj(data)
        }
    }
    private MqttClientPersistence_ets2cj(let data: MqttClientPersistence) {
    }
    public func open(clientId: String, serverURI: String): Unit {
        data.open(clientId, serverURI)
    }
    public func close(): Unit {
        data.close()
    }
    public func put(key: String, persistable: MqttPersistable_cj): Unit {
        let p: MqttPersistable = MqttPersistable_cj2ets(persistable)
        data.put(key, p)
    }
    public func get(key: String): MqttPersistable_cj {
        MqttPersistable_ets2cj(data.get(key))
    }
    public func remove(key: String): Unit {
        data.remove(key)
    }
    public func keys(): Iterator<String> {
        data.keys().toArray().iterator()
    }
    public func clear(): Unit {
        data.clear()
    }
    public func containsKey(key: String): Bool {
        data.containsKey(key)
    }
    public func isClosed(): Bool {
        data.isClosed()
    }
}

public interface MqttClientPersistence <: JSInteropType<MqttClientPersistence> {
    func open(clientId: String, serverURI: String): Unit
    func close(): Unit
    func put(key: String, persistable: MqttPersistable): Unit
    func get(key: String): MqttPersistable
    func remove(key: String): Unit
    func keys(): JSArrayEx<String>
    func clear(): Unit
    func containsKey(key: String): Bool
    func isClosed(): Bool
    static func fromJSValue(context: JSContext, input: JSValue): MqttClientPersistence {
        MqttClientPersistence_ArkTS_Interop_Identifier.fromJSValue(context, input)
    }
    static func toArkTsType(): String {
        "interface"
    }
}

public class MqttClientPersistence_ArkTS_Interop_Identifier <: MqttClientPersistence & JSInteropType<MqttClientPersistence_ArkTS_Interop_Identifier> {
    protected let context_: JSContext
    protected let hostObj: JSObject
    init(context: JSContext, obj: JSObject) {
        this.context_ = context
        this.hostObj = obj
    }
    public func toJSValue(context: JSContext): JSValue {
        hostObj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue): MqttClientPersistence_ArkTS_Interop_Identifier {
        return MqttClientPersistence_ArkTS_Interop_Identifier(context, input.asObject(context))
    }
    public static func toArkTsType(): String {
        "interface"
    }
    public func open(clientId: String, serverURI: String): Unit {
        let fn = this.hostObj["open"].asFunction(context_)
        let arg1760511157697583000 = clientId.toJSValue(context_)
        let arg1760511157697607700 = serverURI.toJSValue(context_)
        let RET = fn.call([arg1760511157697583000, arg1760511157697607700])
        Unit.fromJSValue(context_, RET)
    }
    public func close(): Unit {
        let fn = this.hostObj["close"].asFunction(context_)
        let RET = fn.call([])
        Unit.fromJSValue(context_, RET)
    }
    public func put(key: String, persistable: MqttPersistable): Unit {
        let fn = this.hostObj["put"].asFunction(context_)
        let arg1760511157697747500 = key.toJSValue(context_)
        let arg1760511157697760000 = persistable.toJSValue(context_)
        let RET = fn.call([arg1760511157697747500, arg1760511157697760000])
        Unit.fromJSValue(context_, RET)
    }
    public func get(key: String): MqttPersistable {
        let fn = this.hostObj["get"].asFunction(context_)
        let arg1760511157697843100 = key.toJSValue(context_)
        let RET = fn.call([arg1760511157697843100])
        MqttPersistable.fromJSValue(context_, RET)
    }
    public func remove(key: String): Unit {
        let fn = this.hostObj["remove"].asFunction(context_)
        let arg1760511157697936900 = key.toJSValue(context_)
        let RET = fn.call([arg1760511157697936900])
        Unit.fromJSValue(context_, RET)
    }
    public func keys(): JSArrayEx<String> {
        let fn = this.hostObj["keys"].asFunction(context_)
        let RET = fn.call([])
        JSArrayEx<String>.fromJSValue(context_, RET)
    }
    public func clear(): Unit {
        let fn = this.hostObj["clear"].asFunction(context_)
        let RET = fn.call([])
        Unit.fromJSValue(context_, RET)
    }
    public func containsKey(key: String): Bool {
        let fn = this.hostObj["containsKey"].asFunction(context_)
        let arg1760511157698124700 = key.toJSValue(context_)
        let RET = fn.call([arg1760511157698124700])
        Bool.fromJSValue(context_, RET)
    }
    public func isClosed(): Bool {
        let fn = this.hostObj["isClosed"].asFunction(context_)
        let RET = fn.call([])
        Bool.fromJSValue(context_, RET)
    }
}

public class MemoryPersistence <: SharedObject & JSInteropType<MemoryPersistence> & MqttClientPersistence {
    static init() {
        JSModule.registerClass("MemoryPersistence") {
            context =>
                let clazz = context.clazz(jsConstructor)
                clazz.addMethod("open", context.function(open_ArkTS_Interop_Identifier))
                clazz.addMethod("close", context.function(close_ArkTS_Interop_Identifier))
                clazz.addMethod("put", context.function(put_ArkTS_Interop_Identifier))
                clazz.addMethod("get", context.function(get_ArkTS_Interop_Identifier))
                clazz.addMethod("remove", context.function(remove_ArkTS_Interop_Identifier))
                clazz.addMethod("keys", context.function(keys_ArkTS_Interop_Identifier))
                clazz.addMethod("clear", context.function(clear_ArkTS_Interop_Identifier))
                clazz.addMethod("containsKey", context.function(containsKey_ArkTS_Interop_Identifier))
                clazz.addMethod("isClosed", context.function(isClosed_ArkTS_Interop_Identifier))
                return clazz
        }
    }
    public MemoryPersistence() {
    }
    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
        JSCurrentJSContext.set(context)
        let clazz = MemoryPersistence()
        JSCurrentJSContext.unset()
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = context.external(clazz)
        thisObject.attachCJObject(jsExternal)
        return thisObject.toJSValue()
    }
    public func open(clientId: String, serverURI: String): Unit {
        data.open(clientId, serverURI)
    }
    public func close(): Unit {
        data.close()
    }
    public func put(key: String, persistable: MqttPersistable): Unit {
        data.put(key, MqttPersistable_ets2cj(persistable))
    }
    public func get(key: String): MqttPersistable {
        MqttPersistable_cj2ets(data.get(key))
    }
    public func remove(key: String): Unit {
        data.remove(key)
    }
    public func keys(): JSArrayEx<String> {
        let arr = data.keys() |> collectArray
        JSArrayEx(arr)
    }
    public func clear(): Unit {
        data.clear()
    }
    public func containsKey(key: String): Bool {
        data.containsKey(key)
    }
    public func isClosed(): Bool {
        data.isClosed()
    }
    public static func open_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157702980800 = String.fromJSValue(context, callInfo[0])
        let arg1760511157703005200 = String.fromJSValue(context, callInfo[1])
        JSCurrentJSContext.set(context)
        let RET = clazz.open(arg1760511157702980800, arg1760511157703005200)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func close_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.close()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func put_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157703345100 = String.fromJSValue(context, callInfo[0])
        let arg1760511157703364800 = MqttPersistable.fromJSValue(context, callInfo[1])
        JSCurrentJSContext.set(context)
        let RET = clazz.put(arg1760511157703345100, arg1760511157703364800)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func get_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157703515900 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.get(arg1760511157703515900)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func remove_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157703671900 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.remove(arg1760511157703671900)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func keys_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.keys()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func clear_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.clear()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func containsKey_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157704288600 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.containsKey(arg1760511157704288600)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func isClosed_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.isClosed()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public func toJSValue(context: JSContext): JSValue {
        let ext = context.external(this)
        let obj = context.object()
        obj["open"] = context.function(open_ArkTS_Interop_Identifier).toJSValue()
        obj["close"] = context.function(close_ArkTS_Interop_Identifier).toJSValue()
        obj["put"] = context.function(put_ArkTS_Interop_Identifier).toJSValue()
        obj["get"] = context.function(get_ArkTS_Interop_Identifier).toJSValue()
        obj["remove"] = context.function(remove_ArkTS_Interop_Identifier).toJSValue()
        obj["keys"] = context.function(keys_ArkTS_Interop_Identifier).toJSValue()
        obj["clear"] = context.function(clear_ArkTS_Interop_Identifier).toJSValue()
        obj["containsKey"] = context.function(containsKey_ArkTS_Interop_Identifier).toJSValue()
        obj["isClosed"] = context.function(isClosed_ArkTS_Interop_Identifier).toJSValue()
        obj.attachCJObject(ext)
        obj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue) {
        let jsObj = input.asObject(context)
        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
        let obj = jsExt.cast<MemoryPersistence>() ?? throw Exception("class: get clazz failed.")
        return obj
    }
    public static func toArkTsType(): String {
        "class"
    }
    let data = MemoryPersistence_cj()
}

public class MqttDefaultFilePersistence <: SharedObject & JSInteropType<MqttDefaultFilePersistence> & MqttClientPersistence {
    static init() {
        JSModule.registerClass("MqttDefaultFilePersistence") {
            context =>
                let clazz = context.clazz(jsConstructor)
                clazz.addMethod("open", context.function(open_ArkTS_Interop_Identifier))
                clazz.addMethod("close", context.function(close_ArkTS_Interop_Identifier))
                clazz.addMethod("put", context.function(put_ArkTS_Interop_Identifier))
                clazz.addMethod("get", context.function(get_ArkTS_Interop_Identifier))
                clazz.addMethod("remove", context.function(remove_ArkTS_Interop_Identifier))
                clazz.addMethod("keys", context.function(keys_ArkTS_Interop_Identifier))
                clazz.addMethod("clear", context.function(clear_ArkTS_Interop_Identifier))
                clazz.addMethod("containsKey", context.function(containsKey_ArkTS_Interop_Identifier))
                clazz.addMethod("isClosed", context.function(isClosed_ArkTS_Interop_Identifier))
                return clazz
        }
    }
    public MqttDefaultFilePersistence(logDir: String) {
        data = MqttDefaultFilePersistence_cj(logDir)
    }
    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
        let arg1 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let clazz = MqttDefaultFilePersistence(arg1)
        JSCurrentJSContext.unset()
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = context.external(clazz)
        thisObject.attachCJObject(jsExternal)
        return thisObject.toJSValue()
    }
    public func open(clientId: String, serverURI: String): Unit {
        data.open(clientId, serverURI)
    }
    public func close(): Unit {
        data.close()
    }
    public func put(key: String, persistable: MqttPersistable): Unit {
        data.put(key, MqttPersistable_ets2cj(persistable))
    }
    public func get(key: String): MqttPersistable {
        MqttPersistable_cj2ets(data.get(key))
    }
    public func remove(key: String): Unit {
        data.remove(key)
    }
    public func keys(): JSArrayEx<String> {
        let arr = data.keys() |> collectArray
        JSArrayEx(arr)
    }
    public func clear(): Unit {
        data.clear()
    }
    public func containsKey(key: String): Bool {
        data.containsKey(key)
    }
    public func isClosed(): Bool {
        data.isClosed()
    }
    public static func open_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157702980800 = String.fromJSValue(context, callInfo[0])
        let arg1760511157703005200 = String.fromJSValue(context, callInfo[1])
        JSCurrentJSContext.set(context)
        let RET = clazz.open(arg1760511157702980800, arg1760511157703005200)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func close_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.close()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func put_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157703345100 = String.fromJSValue(context, callInfo[0])
        let arg1760511157703364800 = MqttPersistable.fromJSValue(context, callInfo[1])
        JSCurrentJSContext.set(context)
        let RET = clazz.put(arg1760511157703345100, arg1760511157703364800)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func get_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157703515900 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.get(arg1760511157703515900)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func remove_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157703671900 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.remove(arg1760511157703671900)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func keys_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.keys()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func clear_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.clear()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func containsKey_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        let arg1760511157704288600 = String.fromJSValue(context, callInfo[0])
        JSCurrentJSContext.set(context)
        let RET = clazz.containsKey(arg1760511157704288600)
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public static func isClosed_ArkTS_Interop_Identifier(context: JSContext, callInfo: JSCallInfo): JSValue {
        let thisArg = callInfo.thisArg
        let thisObject = thisArg.asObject(context)
        let jsExternal = thisObject.getAttachInfo() ?? throw Exception("class: get external failed.")
        let clazz = jsExternal.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        JSCurrentJSContext.set(context)
        let RET = clazz.isClosed()
        JSCurrentJSContext.unset()
        RET.toJSValue(context)
    }
    public func toJSValue(context: JSContext): JSValue {
        let ext = context.external(this)
        let obj = context.object()
        obj["open"] = context.function(open_ArkTS_Interop_Identifier).toJSValue()
        obj["close"] = context.function(close_ArkTS_Interop_Identifier).toJSValue()
        obj["put"] = context.function(put_ArkTS_Interop_Identifier).toJSValue()
        obj["get"] = context.function(get_ArkTS_Interop_Identifier).toJSValue()
        obj["remove"] = context.function(remove_ArkTS_Interop_Identifier).toJSValue()
        obj["keys"] = context.function(keys_ArkTS_Interop_Identifier).toJSValue()
        obj["clear"] = context.function(clear_ArkTS_Interop_Identifier).toJSValue()
        obj["containsKey"] = context.function(containsKey_ArkTS_Interop_Identifier).toJSValue()
        obj["isClosed"] = context.function(isClosed_ArkTS_Interop_Identifier).toJSValue()
        obj.attachCJObject(ext)
        obj.toJSValue()
    }
    public static func fromJSValue(context: JSContext, input: JSValue) {
        let jsObj = input.asObject(context)
        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
        let obj = jsExt.cast<MqttDefaultFilePersistence>() ?? throw Exception("class: get clazz failed.")
        return obj
    }
    public static func toArkTsType(): String {
        "class"
    }
    let data: MqttDefaultFilePersistence_cj
}
*/
