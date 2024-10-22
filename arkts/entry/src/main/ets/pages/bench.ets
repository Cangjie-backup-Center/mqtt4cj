import {
  MqttAsync,
  MqttClientOptions,
  MqttConnectOptions,
  MqttSubscribeOptions,
  MqttPublishOptions,
  MqttResponse,
  MqttMessage,
  MqttClient,
  MqttQos,
  MqttPersistenceType
} from '@ohos/mqtt';
import { systemDateTime } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { fileIo as fs } from '@kit.CoreFileKit';
import { fileUri } from '@kit.CoreFileKit';

let downloadPath = '/data/storage/el2/base/haps/entry/cache/mqtt.log'
downloadPath = new fileUri.FileUri('/data/storage/el2/base/haps/entry/cache/mqtt.log').path
hilog.info(0, "mqtt_bench_arkts", downloadPath)
let logfs = fs.createStreamSync(downloadPath, 'a+')

function log(msg: string) {
  hilog.info(0, "mqtt_bench_arkts", msg)
  logfs.writeSync(`${new Date()} mqtt_bench_arkts ${msg}\n`)
  logfs.flushSync()
}

function getPersistenceName(per: MqttPersistenceType): string {
  let pertype = `${per}`
  if (per == 0) {
    pertype = '  File'
  } else if (per == 1) {
    pertype = 'Memory'
  }
  return pertype
}

export class BenchTest_Common {
  mqttserver = "tcp://10.56.237.147"
  opt: MqttConnectOptions = { connectTimeout: 300, userName: "", password: "" }
  payload = "hello"

  async benchSub(count: number, qos: MqttQos, per: MqttPersistenceType) {
    let client = MqttAsync.createMqtt({
      url: this.mqttserver,
      clientId: "sub",
      persistenceType: per,
    })
    await client.connect(this.opt)

    let listener = new BenchMsgListener(count, client, `${getPersistenceName(per)}_mqtt_subcribe_qos_${qos}_${count} `)

    let max = count
    let waiter = new Promise<number>((resolve, reject) => {
      client.messageArrived((err, data) => {
        max--
        if (max < 0) {
          let end = systemDateTime.getTime(true)
          resolve(end)
          client.disconnect().then(() => {
            client.destroy()
          })
        }
      })
      listener.start = systemDateTime.getTime(true)
      client.subscribe({ topic: "1", qos: qos })
    })

    let end = await waiter
    log(`${getPersistenceName(per)}_mqtt_subcribe_qos_${qos}_${count} ${(end - listener.start) / count} ns/op`)
  }

  async benchPub(count: number, qos: MqttQos, per: MqttPersistenceType) {
    let client = MqttAsync.createMqtt({
      url: this.mqttserver,
      clientId: "pub",
      persistenceType: per,
    })
    await client.connect(this.opt)
    let pubOpt: MqttPublishOptions = { topic: "1", payload: this.payload, qos: qos }

    let start = systemDateTime.getTime(true)
    for (let i = 0; i < count; i++) {
      await client.publish(pubOpt)
    }
    let end = systemDateTime.getTime(true) - start

    await client.disconnect()
    await client.destroy()

    log(`${getPersistenceName(per)}_mqtt_publish_qos_${qos}_${count} ${end / count} ns/op`)
  }

  async getMessage(count: number, qos: MqttQos) {
    let per: MqttPersistenceType = 1
    let client = MqttAsync.createMqtt({
      url: this.mqttserver,
      clientId: "publoop",
      persistenceType: per,
    })
    await client.connect(this.opt)
    while (true) {
      client.publish({
        topic: "1",
        payload: this.payload,
        qos: qos
      })
    }
    client.disconnect()
    client.destroy()
  }
}

/* AsyncCallback<MqttResponse> */
class BenchMsgListener {
  max: number
  count: number
  msg: string
  client: MqttClient
  start: number = -1
  end: number = -1
  doing = true
  wait: Promise<number>
  resolve: (value: number) => void = (n) => {
    log("error messageArrived resolve")
  }

  constructor(maxcount: number, client: MqttClient, msg: string) {
    this.max = maxcount
    this.count = maxcount
    this.client = client
    this.msg = msg
    this.wait = new Promise((resolve, reject) => {
      this.resolve = resolve
    })
  }

  async messageArrived(err: Error, data: MqttMessage) {
    this.count--
    if (this.doing && this.count <= 0) {
      this.doing = false
      this.end = systemDateTime.getTime(true)
      log(`${this.msg} ${(this.end - this.start) / this.max} ns/op`)
      await this.client.disconnect()
      await this.client.destroy()
      this.resolve(this.end)
    }
  }
}

let ins: BenchTest_Common = new BenchTest_Common()
let counts = [1, 10, 100, 1000, 10000]
let qos0: MqttQos = 0
let qos1: MqttQos = 1
let qos2: MqttQos = 2
let perFile: MqttPersistenceType = 1 // 0 arkts file error
let perMem: MqttPersistenceType = 1

export async function mqtt_publish_qos_0_1() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchPub(count, qos0, perMem)
  }
}

export async function mqtt_publish_qos_0_2() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchPub(count, qos0, perFile)
  }
}

export async function mqtt_publish_qos_1_1() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchPub(count, qos1, perMem)
  }
}

export async function mqtt_publish_qos_1_2() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchPub(count, qos1, perFile)
  }
}

export async function mqtt_publish_qos_2_1() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchPub(count, qos2, perMem)
  }
}

export async function mqtt_publish_qos_2_2() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchPub(count, qos2, perFile)
  }
}

export async function mqtt_subcribe_qos_0() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchSub(count, qos0, perFile)
  }
}

export async function mqtt_subcribe_qos_1() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchSub(count, qos1, perFile)
  }
}

export async function mqtt_subcribe_qos_2() {
  for (let i = 0; i < counts.length; i++) {
    let count = counts[i]
    await ins.benchSub(count, qos2, perFile)
  }
}