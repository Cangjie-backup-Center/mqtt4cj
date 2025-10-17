import {
  IMqttMessageListener,
  MqttClient,
  MqttClientPersistence,
  MqttConnectOptions,
  MqttMessage
} from '@cangjie-tpc/mqtt_hybrid';
import { util } from '@kit.ArkTS';
import { systemDateTime } from '@kit.BasicServicesKit';
import { CountDownLatch } from './CountDownLatch';

let textDecoder = new util.TextDecoder()
let textEncoder = new util.TextEncoder()

export class BenchTest_Common {
  mqttserver: string = "tcp://172.23.174.185:1883"
  opt: MqttConnectOptions = (() => {
    let opt = new MqttConnectOptions()
    opt.setMaxInflight(1024)
    return opt
  })()
  payload: Uint8Array = textEncoder.encodeInto("hello")

  async benchSub(count: number, qos: number, per: MqttClientPersistence) {
    let client = new MqttClient(this.mqttserver, "sub", per)
    client.connect(this.opt)
    let listener = new BenchMsgListener(new CountDownLatch(count))

    let start = systemDateTime.getTime(true)
    client.subscribe("1", qos, listener)
    await listener.counter.await()
    let end = systemDateTime.getTime(true) - start

    client.disconnectForcibly()
    if (per) {
      console.error(`MqttDefaultFilePersistence_mqtt_subcribe_qos_${qos}_${count} ${end / count} ns/op`)
    } else {
      console.error(`MemoryPersistence_mqtt_subcribe_qos_${qos}_${count} ${end / count} ns/op`)
    }
  }

  benchPub(count: number, qos: number, per: MqttClientPersistence) {
    let client = new MqttClient(this.mqttserver, "pub", per)
    client.connect(this.opt)
    // client.setCallback(mycallbak())

    let start = systemDateTime.getTime(true)
    for (let i = 0; i < count; i++) {
      client.publish("1", this.payload, qos, false)
    }
    let end = systemDateTime.getTime(true) - start

    client.disconnectForcibly()
    if (per) {
      console.error(`MqttDefaultFilePersistence_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op`)
    } else {
      console.error(`MemoryPersistence_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op`)
    }
  }

  getMessage(_: number, qos: number): void {
    setTimeout(() => {
      let per: MqttClientPersistence = undefined;
      let client: MqttClient = new MqttClient(this.mqttserver, "pub", per)
      try {
        client.connect(this.opt)
        while (true) {
          client.publish("1", this.payload, qos, false)
        }
      } catch (e) {
        // console.error("e >> ${e.toString()}")
      } finally {
        client.disconnectForcibly()
      }
    }, 0)
  }
}

class BenchMsgListener implements IMqttMessageListener {
  counter: CountDownLatch

  constructor(counter: CountDownLatch) {
    this.counter = counter
  }

  public messageArrived(topic: string, message: MqttMessage | undefined): void {
    this.counter.countDown()
  }
}

let ins: BenchTest_Common = new BenchTest_Common()
let counts = [1, 10, 100, 1000/*, 10000*/]
let qos = 0

export async function test_publish(): Promise<void> {
  let per: MqttClientPersistence = undefined
  for (let count of counts) {
    ins.benchPub(count, qos, per)
  }
}

export async function test_file_cache(): Promise<void> {
  let per: MqttClientPersistence = '/data/storage/el2/base/haps/entry/cache'
  for (let count of counts) {
    ins.benchPub(count, qos, per)
  }
}

export async function test_subscribe() {
  let per: MqttClientPersistence = undefined
  // ins.getMessage(counts[counts.size -1],qos)
  for (let count of counts) {
    await ins.benchSub(count, qos, per)
  }
}