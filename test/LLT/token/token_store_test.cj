// EXEC: cjc %import-path %L %l %f  --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.time.*
public import std.sync.*

/*
main(): Int64 {
    let tester = Tester()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class Tester {
    @TestCase
    public func t1(): Unit {
        let store = CommsTokenStore("cilentid1")
        let mqtttoken = MqttToken("cilentid1")
        let head: Array<Byte> = [64, 4, 108, 111, 118, 101]
        let data: MqttPersistentData = MqttPersistentData("datakey", head, 0, head.size, None, 0, 0)
        let msg = MqttWireMessage.createWireMessage(data)
        let key = msg.getKey()
        // store.saveToken(mqtttoken)
        @PowerAssert(key == "27759")
    }
    @TestCase
    public func t5(): Unit {
        let store: CommsTokenStore = CommsTokenStore("cilentid1")

        let message: MqttPingReq = MqttPingReq()
        @PowerAssert(store.getToken(message).isNone())
        @PowerAssert(store.getToken("key").isNone())
        store.removeToken(message)
        store.removeToken(None<MqttWireMessage>)
        store.removeToken("key")
        store.removeToken(None<String>)

        store.open()

        let outstandingDelTokens: Array<MqttDeliveryToken> = store.getOutstandingDelTokens()
        @PowerAssert(outstandingDelTokens.size == 0)

        let outstandingTokens = store.getOutstandingTokens()
        @PowerAssert(outstandingTokens.size == 0)

        store.clear()

        @PowerAssert(store.count() == 0)

        @PowerAssert(store.toString() == "")
    }
}
