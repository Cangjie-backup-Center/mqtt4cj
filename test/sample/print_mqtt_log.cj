// EXEC: cjc %import-path %L %l %f
// EXEC: ./main 

import mqtt4cj.mqttv3.*
internal import net.tls.*
internal import std.time.*
internal import std.sync.*
internal import log.*

class MyLogger <: Logger {
    public override func close() {}
    public override func isClosed() {
        false
    }
    public override func log(record: LogRecord): Unit {
        println("${record.time.toString("HH:mm:ss")} ${record.level} ${record.message} ")
    }
    public override func withAttrs(attrs: Array<Attr>) {
        this
    }
    public mut override prop level: LogLevel {
        get() {LogLevel.ALL}
        set(_) {}
    }
}

main(): Unit {
    // 通过log包的GlobalLogger机制 接管mqtt内部业务日志输出
    setMqttLogger(MyLogger())

    let mqttClient: MqttClient = MqttClient("ssl://broker.emqx.io", "clientId${DateTime.now().nanosecond}", MemoryPersistence())
    let opt = MqttConnectOptions()
    var tlscfg = TlsClientConfig()
    tlscfg.verifyMode = TrustAll
    opt.setTlsClientConfig(tlscfg)
    // opt.setConnectionTimeout(Duration.second*100)
    let connectToken = mqttClient.connect()

    // 订阅 "topic_89" 消息由 MyMsgListener 处理
    mqttClient.subscribe("topic_89", MyMsgListener())
    mqttClient.publish("topic_89", "hello".toArray(), 0, false)
    sleep(Duration.second)

    mqttClient.disconnect()
    mqttClient.close()
}

class MyMsgListener <: IMqttMessageListener {
    public func messageArrived(topic: String, message: MqttMessage): Unit {
        let msgstr: String = String.fromUtf8(message.getPayload())
        println("1.1 ${topic} ${msgstr}")
    }
}
