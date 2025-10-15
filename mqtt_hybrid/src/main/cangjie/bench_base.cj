package mqtt_hybrid
import mqtt4cj.mqttv3.*
//import stdx.crypto.x509.*
//import stdx.encoding.base64.*
//import stdx.encoding.url.*
//import stdx.encoding.hex.*
//import stdx.net.http.*
//import stdx.net.tls.*
//import std.collection.*
//import std.overflow.*
//import std.net.*
import std.sync.*
import std.time.*
//import std.unicode.*
//import std.unittest.*
//import std.unittest.testmacro.*
//import std.runtime.*


public class BenchTest_Common {
    let mqttserver = "tcp://127.0.0.1"
    let opt = {
        =>
        let opt = MqttConnectOptions()
        opt.setMaxInflight(1024)
        opt
    }()
    let payload = "hello".toArray()

    func benchSub(count: Int, qos: Int,per: MqttClientPersistence) {
        let client = MqttClient(mqttserver, "sub", per)
        client.connect(opt)
        let listener = BenchMsgListener(SyncCounter(count))

        let start = DateTime.now()
        client.subscribe("1", qos,listener)
        listener.counter.waitUntilZero()
        let end = (DateTime.now() - start).toNanoseconds()

        client.disconnectForcibly()
        if(per is MemoryPersistence){
            println("MemoryPersistence_mqtt_subcribe_qos_${qos}_${count} ${end / count} ns/op")
        }
        if(per is MqttDefaultFilePersistence){
            println("MqttDefaultFilePersistence_mqtt_subcribe_qos_${qos}_${count} ${end / count} ns/op")
        }
    }

    func benchPub(count: Int, qos: Int, per: MqttClientPersistence) {
        let client = MqttClient(mqttserver, "pub", per)
        client.connect(opt)
        // client.setCallback(mycallbak())

        let start = DateTime.now()
        for (_ in 0..count) {
            client.publish("1", payload, qos, false)
        }
        let end = (DateTime.now() - start).toNanoseconds()

        client.disconnectForcibly()
        if(per is MemoryPersistence){
            println("MemoryPersistence_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op")
        }
        if(per is MqttDefaultFilePersistence){
            println("MqttDefaultFilePersistence_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op")
        }
    }

    func getMessage(_: Int ,qos: Int):Unit {
        spawn { =>
            let per : MqttClientPersistence  = MemoryPersistence();
            try (client = MqttClient(mqttserver, "pub", per)){
                client.connect(opt)
                while(true){
                    client.publish("1", payload, qos, false)
                }
                client.disconnectForcibly()
                
            }catch (e:Exception) {
                // println("e >> ${e.toString()}")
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


