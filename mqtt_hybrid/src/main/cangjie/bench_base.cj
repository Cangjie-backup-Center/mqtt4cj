package mqtt_hybrid

import std.sync.*
import std.time.*

public class BenchTest_Common {
    let mqttserver = "tcp://127.0.0.1"
    let opt = {
        =>
            let opt = MqttConnectOptions_cj()
            opt.setMaxInflight(1024)
            opt
    }()
    let payload = "hello".toArray()

    func benchSub(count: Int, qos: Int, per: MqttClientPersistence_cj) {
        let client = MqttClient_cj(mqttserver, "sub", per)
        client.connect(opt)
        let listener = BenchMsgListener(SyncCounter(count))

        let start = DateTime.now()
        client.subscribe("1", qos, listener)
        listener.counter.waitUntilZero()
        let end = (DateTime.now() - start).toNanoseconds()

        client.disconnectForcibly()
        if (per is MemoryPersistence_cj) {
            println("MemoryPersistence_mqtt_subcribe_qos_${qos}_${count} ${end / count} ns/op")
        }
        if (per is MqttDefaultFilePersistence_cj) {
            println("MqttDefaultFilePersistence_mqtt_subcribe_qos_${qos}_${count} ${end / count} ns/op")
        }
    }

    func benchPub(count: Int, qos: Int, per: MqttClientPersistence_cj) {
        let client = MqttClient_cj(mqttserver, "pub", per)
        client.connect(opt)
        // client.setCallback(mycallbak())

        let start = DateTime.now()
        for (_ in 0..count) {
            client.publish("1", payload, qos, false)
        }
        let end = (DateTime.now() - start).toNanoseconds()

        client.disconnectForcibly()
        if (per is MemoryPersistence_cj) {
            println("MemoryPersistence_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op")
        }
        if (per is MqttDefaultFilePersistence_cj) {
            println("MqttDefaultFilePersistence_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op")
        }
    }

    func getMessage(_: Int, qos: Int): Unit {
        spawn {
            =>
                let per: MqttClientPersistence_cj = MemoryPersistence_cj();
                try (client = MqttClient_cj(mqttserver, "pub", per)) {
                    client.connect(opt)
                    while (true) {
                        client.publish("1", payload, qos, false)
                    }
                    client.disconnectForcibly()
                } catch (e: Exception) {
                    // println("e >> ${e.toString()}")
                }
            // finally {
            //     client.disconnectForcibly()
            // }
        }
    }
}

class BenchMsgListener <: IMqttMessageListener_cj {
    BenchMsgListener(let counter: SyncCounter) {}
    public func messageArrived(_: String, _: MqttMessage_cj): Unit {
        counter.dec()
    }
}

let ins: BenchTest_Common = BenchTest_Common()
let counts = [1, 10, 100, 1000, 10000]
var qos = 0

func main1() {
    var per: MqttClientPersistence_cj = MemoryPersistence_cj()
    for (count in counts) {
        ins.benchPub(count, qos, per)
    }

    return 0
}

func main2() {
    var per: MqttClientPersistence_cj = MqttDefaultFilePersistence_cj()
    // ins.getMessage(counts[counts.size -1],qos)
    for (count in counts) {
        ins.benchSub(count, qos, per)
    }

    return 0
}
