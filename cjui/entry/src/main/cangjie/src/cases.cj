/**
 * Created on 018 24/9/18
 */
package ohos_app_cangjie_entry

internal import mqtt4cj.mqttv3.*
internal import net.http.*
internal import ohos.hilog.*
internal import ohos.net.http.*
internal import std.time.*
internal import std.sync.*
internal import std.io.*
internal import std.socket.*
import ohos.file_fileuri.*
import ohos.file_fs.*

let logPath = FileUri("file://docs/storage/Users/currentUser/Download/mqtt.log").path
let fileLogger = FileFs.createStream(logPath, "a+")

public func log(msg: ToString) {
    Hilog.info(0, "mqtt_bench_cjui", msg.toString())
    fileLogger.write("${DateTime.now().toString("yyyy-MM-dd HH:mm:ss.SSS")} mqtt_bench_cjui ${msg}\n")
    fileLogger.flush()
}

public func pub(): Unit {
    log("pub0")
    let mqttClient: MqttAsyncClient = MqttAsyncClient.build("tcp://127.0.0.1", "clientId")
    log("pub1")
    let connectToken = mqttClient.connect().waitForCompletion()
    log("pub2")

    // 发布 "hello" 到 "topic_89"
    let pubToken: IMqttDeliveryToken = mqttClient.publish("topic_89", "hello".toArray(), 2, false)
    log(pubToken.isComplete()) // true
    log(pubToken.getMessageId()) // 1

    mqttClient.disconnect().waitForCompletion()
    mqttClient.close()
}

public func setupserver() {
    // 1. 构建 Server 实例
    let server = ServerBuilder().addr("127.0.0.1").port(8080).build()
    // 2. 注册 HttpRequestHandler
    server.distributor.register(
        "/index",
        {httpContext => httpContext.responseBuilder.body("Hello 仓颉! this is httpserver")}
    )
    // 3. 启动服务
    spawn {server.serve()}
    sleep(Duration.second)
    log("http server on 8080")
}

func testnet() {
    setupserver()

    // 1. 构建 client 实例
    let client = ClientBuilder().build()
    log("testnet1")
    // 2. 发送 request
    //    let rsp = client.get("http://127.0.0.1:8080/index")
    let rsp = client.get("http://10.56.237.147:8000")
    // 3. 读取response
    log("testnet3 ${StringReader(rsp.body).readToEnd()}")
    // 4. 关闭连接
    client.close()
}

func ohosnettest() {
    let httpRequest = createHttp()
    httpRequest.request(
        "https://www.baidu.com/",
        {
            err, resp =>
            if (let Some(e) <- err) {
                Hilog.error(0, "mqttbench", "exception: ${e.message}")
            }
            if (let Some(r) <- resp) {
                Hilog.info(0, "mqttbench", "resp: ${r}")
            } else {
                Hilog.error(0, "mqttbench", "response is none")
            }
        }
    )
}

func sockettest() {
    log("s0")
    let lan = TcpSocket("127.0.0.1", 8000).connect()
    log("s1")
    let wan = TcpSocket("44.232.241.40", 8083).connect()
    log("s2")
}

let a: Int = {
    =>
    log("hello mqtt")
    /*
    package       | wan | lan | device
    -|-|-|-
    ohos.net.http | y   | y   | y
    net.http      | n   | y   | y
    std.socket    | n   | n   | y

    spawn {
        ohosnettest()
    }
    spawn {
        testnet()
    }
    spawn {
        sockettest()
    }
    spawn {
        pub()
    }
     */
    0
}()
