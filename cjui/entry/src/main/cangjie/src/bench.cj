package ohos_app_cangjie_entry

import mqtt4cj.mqttv3.*
import std.time.*

func getPersistenseName(per: MqttClientPersistence): String {
    if (per is MemoryPersistence) {
        "Memory"
    } else {
        "  File"
    }
}

public class BenchTest_Common {
    let mqttserver = "tcp://127.0.0.1"
    let opt = {
        =>
        let opt = MqttConnectOptions()
        opt.setMaxInflight(1024)
        opt
    }()
    let payload = "hello".toArray()

    func benchSub(count: Int, qos: Int, per: MqttClientPersistence) {
        let client = MqttClient(mqttserver, "sub", per)
        client.connect(opt)
        let listener = BenchMsgListener(SyncCounter(count))

        let start = DateTime.now()
        client.subscribe("1", qos, listener)
        listener.counter.waitUntilZero()
        let end = Duration.since(start)

        client.disconnectForcibly()
        log("${getPersistenseName(per)}_mqtt_subcribe_qos_${qos}_${count} ${end.toNanoseconds() / count} ns/op")
    }

    func benchPub(count: Int, qos: Int, per: MqttClientPersistence) {
        let client = MqttClient(mqttserver, "pub", per)
        client.connect(opt)
        // client.setCallback(mycallbak())

        let start = DateTime.now()
        for (_ in 0..count) {
            client.publish("1", payload, qos, false)
        }
        let end = Duration.since(start)

        client.disconnectForcibly()
        log("${getPersistenseName(per)}_mqtt_publish_qos_${qos}_${count} ${end.toNanoseconds() / count} ns/op")
    }

    func getMessage(count: Int, qos: Int): Unit {
        spawn {
            =>
            let per: MqttClientPersistence = MemoryPersistence();
            try (client = MqttClient(mqttserver, "pub", per)) {
                client.connect(opt)
                while (true) {
                    client.publish("1", payload, qos, false)
                }
                client.disconnectForcibly()
            } catch (e: Exception) {
                // log("e >> ${e.toString()}")
            }
            // finally {
            //     client.disconnectForcibly()
            // }
        }
    }
}

class BenchMsgListener <: IMqttMessageListener {
    BenchMsgListener(let counter: SyncCounter) {}
    public func messageArrived(_: String, _: MqttMessage): Unit {
        counter.dec()
    }
}

let ins: BenchTest_Common = BenchTest_Common()
let counts = [1, 10, 100, 1000, 10000]
let qos0 = 0
let qos1 = 1
let qos2 = 2
let perMem: MqttClientPersistence = MemoryPersistence()
let perFile: MqttClientPersistence = MqttDefaultFilePersistence("/data/storage/el2/base/haps/entry/cache")

func mqtt_publish_qos_0_1() {
    for (count in counts) {
        ins.benchPub(count, qos0, perMem)
    }
}

func mqtt_publish_qos_0_2() {
    for (count in counts) {
        ins.benchPub(count, qos0, perFile)
    }
}

func mqtt_publish_qos_1_1() {
    for (count in counts) {
        ins.benchPub(count, qos1, perMem)
    }
}

func mqtt_publish_qos_1_2() {
    for (count in counts) {
        ins.benchPub(count, qos1, perFile)
    }
}

func mqtt_publish_qos_2_1() {
    for (count in counts) {
        ins.benchPub(count, qos2, perMem)
    }
}

func mqtt_publish_qos_2_2() {
    for (count in counts) {
        ins.benchPub(count, qos2, perFile)
    }
}

func mqtt_subcribe_qos_0() {
    for (count in counts) {
        ins.benchSub(count, qos0, perFile)
    }
}

func mqtt_subcribe_qos_1() {
    for (count in counts) {
        ins.benchSub(count, qos1, perFile)
    }
}

func mqtt_subcribe_qos_2() {
    for (count in counts) {
        ins.benchSub(count, qos2, perFile)
    }
}
