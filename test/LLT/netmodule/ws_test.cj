import std.unittest.testmacro.*
@Test
class WsTester {
    @BeforeAll
    static func beforeAll(): Unit {
        setupWsServer()
        println("tcp:${tcpport} tls:${tlsport} ws:${wsport} wss:${wssport}")
    }
    @TestCase
    func t1() {
        let fatory = WebSocketNetworkModuleFactory()
        let netModule = fatory.createNetworkModule(URL.parse("ws://127.0.0.1:${wsport}/ws"), MqttConnectOptions(),
            "clientId1")
        netModule.start()
        let input = netModule.getOutputStream()
        input.write("this is a ws msg".toArray())
        input.flush()
        let output = netModule.getInputStream()
        let buf = Array<Byte>(1024, repeat: 0)
        sleep(Duration.millisecond*500)
        let size = output.read(buf)
        println(String.fromUtf8(buf[..size]))
        
        input.write("this is a ws msg2".toArray())
        input.flush()
        sleep(Duration.millisecond*500)
        let len = output.read(buf)
        println(String.fromUtf8(buf[..len]))

        println(netModule.getServerURI())
        netModule.stop()
    }
    @TestCase
    func t2() {
        let factory = WebSocketNetworkModuleFactory()
        let map = factory.getSupportedUriSchemes()
        @PowerAssert(map.size == 1)
        @PowerAssert(map.contains("ws"))
    }
    @TestCase
    func t3() {
        let factory = WebSocketNetworkModuleFactory()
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
        let factory = WebSocketNetworkModuleFactory()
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
        let netModule = WebSocketNetworkModule(url,"",factory:None,customWebsocketHeaders:HashMap<String, String>([("k1","v1")]),option:MqttConnectOptions())
        try {
            netModule.start()
        }catch (e:Exception) {
            println(e.message)
        }
    }
}
