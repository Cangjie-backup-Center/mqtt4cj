public import crypto.x509.*
public import encoding.base64.*
public import encoding.url.*
public import encoding.hex.*
public import net.http.*
public import net.tls.*
public import std.collection.*
public import std.convert.*
public import std.format.*
public import std.fs.*
public import std.io.*
public import std.math.*
public import std.overflow.*
public import std.os.*
public import std.os.posix.*
public import std.regex.*
public import std.socket.*
public import std.sync.*
public import std.time.*
public import std.unicode.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.runtime.*
public import std.log.*
public import std.console.*
public import std.random.*

/*
生成加密的rsa私钥
openssl genrsa -des3 -out server.pass.key 2048

导出未加密的rsa私钥
openssl rsa -in server.pass.key -out private.pem

生成证书签名请求
openssl req -new -key private.pem -out server.csr -subj "/C=CN/ST=Shanghai/L=Shanghai/O=cetc/OU=cetc/CN=gitlab.cetc.cn"

生成自签名SSL证书
openssl x509 -req -days 3650 -in server.csr -signkey private.pem -out selfsign.crt

https://cloud.tencent.com/developer/article/1558378
*/

var tcpport = 0u16
var tlsport = 0u16
var wsport = 0u16
var wssport = 0u16
let buf = Array<Byte>(1024, item: 0)
let (certificate, privateKey) = {
     =>
    let certPem = String.fromUtf8(File("./selfsign.crt", OpenOption.Open(true, false)).readToEnd())
    let certificate = X509Certificate.decodeFromPem(certPem)
    let keyPem = String.fromUtf8(File("./private.pem", OpenOption.Open(true, false)).readToEnd())
    let privateKey = PrivateKey.decodeFromPem(keyPem)
    (certificate, privateKey)
}()
let tlsClientConfig = {
     =>
    var cfg = TlsClientConfig()
    cfg.verifyMode = TrustAll
    cfg.verifyMode = CustomCA(certificate)
    cfg
}()
let tlsServerConfig = {
     =>
    var cfg = TlsServerConfig(certificate, privateKey)
    cfg.verifyMode = TrustAll
    cfg.verifyMode = CustomCA(certificate)
    cfg
}()
let url = URL.parse("schema://asd")
let illegalurl = URL.parse("schema://asd/")

func setupTcpServer() {
    let serverSocket = TcpServerSocket(bindAt: 0)
    serverSocket.bind()
    tcpport = serverSocket.localAddress.port
    spawn {
        while (true) {
            try (client = serverSocket.accept()) {
                let size = client.read(buf)
                client.write("TcpServer got ${size} bytes: ${String.fromUtf8(buf[..size])}".toArray())
            }
        }
    }
}

func setupTlsServer() {
    let serverSocket = TcpServerSocket(bindAt: 0)
    serverSocket.bind()
    tlsport = serverSocket.localAddress.port
    spawn {
        while (true) {
            try (client = serverSocket.accept()) {
                try (tls = TlsSocket.server(client, serverConfig: tlsServerConfig)) {
                    tls.handshake()
                    let size = tls.read(buf)
                    tls.write("TlsServer got ${size} bytes: ${String.fromUtf8(buf[..size])}".toArray())
                }
            }
        }
    }
}

func handlerWs(ctx: HttpContext): Unit {
    let websocketServer = WebSocket.upgradeFromServer(
        ctx,
        subProtocols: ArrayList<String>(["foo", "bar", "foo1", "mqtt1"]),
        userFunc: {
            request: HttpRequest =>
            let headers = HttpHeaders()
            headers.set("k1", "v1")
            headers
        }
    )
    while (true) {
        let frame = websocketServer.read()
        match (frame.frameType) {
            case CloseWebFrame =>
                websocketServer.write(CloseWebFrame, frame.payload)
                break
            case t =>
                let str = try {
                    String.fromUtf8(frame.payload)
                } catch (_) {
                    frame.payload.toString()
                }
                // println("got ${frame.frameType} ${str}")
                websocketServer.write(BinaryWebFrame, "${ctx.request.url.path} got ${t}: ${str}".toArray())
        }
    }
    websocketServer.closeConn()
}

func setupWsServer() {
    let server = ServerBuilder().addr("127.0.0.1").port(0).build()
    server.distributor.register("/ws", handlerWs)
    spawn {server.serve()}
    sleep(Duration.second)
    wsport = server.port
}

func setupWssServer() {
    let server = ServerBuilder().addr("127.0.0.1").port(0).tlsConfig(tlsServerConfig).build()
    server.distributor.register("/wss", handlerWs)
    spawn {server.serve()}
    sleep(Duration.second)
    wssport = server.port
}
