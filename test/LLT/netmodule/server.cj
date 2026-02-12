public import stdx.crypto.x509.*
public import stdx.encoding.base64.*
public import stdx.encoding.url.*
public import stdx.encoding.hex.*
public import stdx.net.http.*
public import stdx.net.tls.*
import stdx.net.tls.common.*
public import std.collection.*
public import std.convert.*
public import std.fs.*
public import std.io.*
public import std.math.*
public import std.overflow.*
public import std.regex.*
public import std.net.*
public import std.sync.*
public import std.time.*
public import std.unicode.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.runtime.*
public import stdx.log.*
public import std.console.*
public import std.random.*
public import stdx.crypto.common.*
public import stdx.crypto.keys.*
import stdx.crypto.kit.*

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
let buf = Array<Byte>(1024, repeat: 0)
/*
func parsePem(text: String): (Array<X509Certificate>, PrivateKey) {
    let pem = Pem.decode(text)
    let chain = pem |> filter<PemEntry> {entry => entry.label == PemEntry.LABEL_CERTIFICATE} |>
        map<PemEntry, X509Certificate> {entry => X509Certificate.decodeFromDer(entry.body ?? DerBlob())} |> collectArray

    let key = (pem |> filter<PemEntry> {entry => entry.label == PemEntry.LABEL_PRIVATE_KEY} |>
        map<PemEntry, PrivateKey> {entry => GeneralPrivateKey.decodeDer(entry.body ?? DerBlob())} |> first) ?? throw Exception(
        "No private key found in the PEM file")

    if (chain.isEmpty()) {
        throw Exception("No certificates found in the PEM file")
    }

    return (chain, key)
}
*/
let (x509_certificate, certificate, privateKey) = {
     =>
    let certPem = readString(File("./selfsign.crt", OpenMode.ReadWrite))
    let x509_certificate = X509Certificate.decodeFromPem(certPem)
    let certificate = Array<Certificate>(x509_certificate.size){i=>x509_certificate[i]}
    let keyPem = readString(File("./private.pem", OpenMode.ReadWrite))
    let privateKey = RSAPrivateKey.decodeFromPem(keyPem)
    (x509_certificate, certificate, privateKey)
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
    var cfg = TlsServerConfig(x509_certificate, privateKey)
    cfg.verifyMode = TrustAll
    cfg.verifyMode = CustomCA(certificate)
    cfg
}()
let url = URL.parse("schema://asd")
let illegalurl = URL.parse("schema://asd/")

func setupTcpServer() {
    let serverSocket = TcpServerSocket(bindAt: 0)
    serverSocket.bind()
    tcpport = (serverSocket.localAddress as IPSocketAddress).getOrThrow().port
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
    tlsport = (serverSocket.localAddress as IPSocketAddress).getOrThrow().port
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
    sleep(Duration.millisecond*500)
    wsport = server.port
}

func setupWssServer() {
    let server = ServerBuilder().addr("127.0.0.1").port(0).tlsConfig(tlsServerConfig).build()
    server.distributor.register("/wss", handlerWs)
    spawn {server.serve()}
    sleep(Duration.millisecond*500)
    wssport = server.port
}
