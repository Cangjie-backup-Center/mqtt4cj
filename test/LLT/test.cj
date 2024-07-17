// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main
public import mqtt4cj.mqttv3.*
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
main(): Int64 {
    let tester = Tester()
    tester.execute()
    tester.printResult()
    0
}
*/

@Test
public class Tester {
    @TestCase
    func t1(): Unit {
        this.asd(classc: c1(123))
    }
    func asd(classc!: c1 = c1(222)): Unit {
    }
    @TestCase
    func t2(): Unit {
        var tlsConfig = TlsClientConfig()
        tlsConfig.verifyMode = TrustAll
        let TcpSocketConnector = {
            authority: SocketAddress =>
            let socket = TcpSocket("www.baidu.com", 443)
            socket.connect()
            return socket
        }
        let client = ClientBuilder().tlsConfig(tlsConfig).connector(TcpSocketConnector).build()

        let response = client.get("https://www.baidu.com")
        println(response)
    }
    @TestCase
    func t3(): Unit {
        let brokerUri = URL.parse("http://asd")
        println(brokerUri.path)
        println(brokerUri.rawPath)
        let port: UInt16 = try {
            UInt16.parse(brokerUri.port)
        } catch (_) {
            1883
        }
        println(port)
    }
}
class c1 {
    init(i: Int64) {
        println(i)
    }
}
