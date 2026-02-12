import std.unittest.testmacro.*
public import stdx.crypto.common.*
public import stdx.crypto.keys.*
import stdx.crypto.kit.*
@Test
class TlsTester {
    @BeforeAll
    static func beforeAll(): Unit {
        setupTlsServer()
        println("tcp:${tcpport} tls:${tlsport} ws:${wsport} wss:${wssport}")
    }
    @TestCase
    func t1() {
        let certPem = readString(File("./selfsign.crt", OpenMode.ReadWrite))
        let certificate = X509Certificate.decodeFromPem(certPem)
        let keyPem = readString(File("./private.pem", OpenMode.ReadWrite))
        let privateKey = RSAPrivateKey.decodeFromPem(keyPem)
        var cfg = TlsClientConfig()
        cfg.verifyMode = CustomCA(Array<Certificate>(certificate.size){i=>certificate[i]})

        let fatory = TLSNetworkModuleFactory()
        let opt = MqttConnectOptions()
        opt.setTlsClientConfig(cfg)
        let netModule = fatory.createNetworkModule(URL.parse("tls://127.0.0.1:${tlsport}"), opt, "clientId1")
        netModule.start()
        let input = netModule.getOutputStream()
        input.write("this is a tls msg".toArray())
        input.flush()
        let output = netModule.getInputStream()
        let buf = Array<Byte>(1024, repeat: 0)
        let size = output.read(buf)
        println(String.fromUtf8(buf[..size]))
        println(netModule.getServerURI())
        netModule.stop()
    }
    @TestCase
    func t2() {
        let factory = TLSNetworkModuleFactory()
        let map = factory.getSupportedUriSchemes()
        @PowerAssert(map.size == 1)
        @PowerAssert(map.contains("ssl"))
    }
    @TestCase
    func t3() {
        let factory = TLSNetworkModuleFactory()
        try {
            factory.validateURI(illegalurl)
        } catch (e: IllegalArgumentException) {
            // @PowerAssert(e.message == "URI path must be empty \"${illegalurl}\"")
            return
        }
        throw Exception()
    }
    @TestCase
    func t4() {
        let factory = TLSNetworkModuleFactory()
        factory.createNetworkModule(url, MqttConnectOptions(), "clientId")
        try {
            factory.createNetworkModule(illegalurl, MqttConnectOptions(), "clientId")
        } catch (e: IllegalArgumentException) {
            return
        }
        throw Exception()
    }
    @TestCase
    func t5() {
        let netModule = TLSNetworkModule(url,"",factory: {str:String=>TcpSocket("127.0.0.1",tlsport)},cfg:tlsClientConfig,option:MqttConnectOptions())
        try {
            netModule.start()
        }catch (e:Exception) {
            println(e.message)
        }
    }
}
