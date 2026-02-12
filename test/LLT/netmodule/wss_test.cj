import std.unittest.testmacro.*
@Test
class WssTester {
    @BeforeAll
    static func beforeAll(): Unit {
        setupWssServer()
        println("tcp:${tcpport} tls:${tlsport} ws:${wsport} wss:${wssport}")
    }
    @TestCase
    func t1() {
        let fatory = WebSocketSecureNetworkModuleFactory()
        let opt = MqttConnectOptions()
        opt.setTlsClientConfig(tlsClientConfig)
        let netModule = fatory.createNetworkModule(URL.parse("wss://127.0.0.1:${wssport}/wss"), opt, "clientId1")
        netModule.start()
        let input = netModule.getOutputStream()
        input.write("this is a wss msg".toArray())
        input.flush()
        let output = netModule.getInputStream()
        let buf = Array<Byte>(1024, repeat: 0)
        sleep(Duration.millisecond*500)
        let size = output.read(buf)
        println(String.fromUtf8(buf[..size]))
        println(netModule.getServerURI())
        netModule.stop()
    }
    @TestCase
    func t2() {
        let factory = WebSocketSecureNetworkModuleFactory()
        let map = factory.getSupportedUriSchemes()
        @PowerAssert(map.size == 1)
        @PowerAssert(map.contains("wss"))
    }
    @TestCase
    func t3() {
        let factory = WebSocketSecureNetworkModuleFactory()
            factory.validateURI(illegalurl)
        // try {
        // } catch (e: IllegalArgumentException) {
        //     // @PowerAssert(e.message == "URI path must be empty \"${illegalurl}\"")
        //     return
        // }
        // throw Exception()
    }
    @TestCase
    func t4() {
        let factory = WebSocketSecureNetworkModuleFactory()
        factory.createNetworkModule(url, MqttConnectOptions(), "clientId")
            factory.createNetworkModule(illegalurl, MqttConnectOptions(), "clientId")
        // try {
        // } catch (e: IllegalArgumentException) {
        //     return
        // }
        // throw Exception()
    }
    @TestCase
    func t5() {
        let netModule = WebSocketSecureNetworkModule (url,"",factory:None,customWebsocketHeaders:HashMap<String, String>([("k1","v1")]),option:MqttConnectOptions())
        try {
            netModule.start()
        }catch (e:Exception) {
            println(e.message)
        }
    }
}
