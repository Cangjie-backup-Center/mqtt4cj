import std.unittest.testmacro.*
@Test
class TcpTester {
    @BeforeAll
    static func beforeAll(): Unit {
        setupTcpServer()
        println("tcp:${tcpport} tls:${tlsport} ws:${wsport} wss:${wssport}")
    }
    @TestCase
    func t1() {
        let fatory = TCPNetworkModuleFactory()
        let netModule = fatory.createNetworkModule(
            URL.parse("tcp://127.0.0.1:${tcpport}"),
            MqttConnectOptions(),
            "clientId1"
        )
        netModule.start()
        let input = netModule.getOutputStream()
        input.write("this is a tcp msg".toArray())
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
        let factory = TCPNetworkModuleFactory()
        let map = factory.getSupportedUriSchemes()
        @PowerAssert(map.size == 1)
        @PowerAssert(map.contains("tcp"))
    }
    @TestCase
    func t3() {
        let factory = TCPNetworkModuleFactory()
        try {
            factory.validateURI(illegalurl)
        } catch (e: IllegalArgumentException) {
            @PowerAssert(e.message == "URI path must be empty \"${illegalurl}\"")
            return
        }
        throw Exception()
    }
    @TestCase
    func t4() {
        let factory = TCPNetworkModuleFactory()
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
        let netModule = TCPNetworkModule(url,"",factory: {str:String=>TcpSocket("",0)},option:MqttConnectOptions())
        try {
            netModule.start()
        }catch (e:MqttException) {
            println(e.message)
        }
        println("tcp t5")
    }
}
