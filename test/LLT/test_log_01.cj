// DEPENDENCE: log.cj
// EXEC: cjc %import-path %L %l %f log.cj
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import stdx.log.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*

main(): Int64 {
    let test = logTest()
    test.logTest1()
    test.logTest2()
    test.logTest3()
    test.logTest4()
    test.logTest5()
    test.logTest6()
    test.logTest7()
    test.logTest8()
    test.logTest9()
    return 0
}

@Test
public class logTest {
    @TestCase
    public func logTest1(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118")
        sleep(Duration.millisecond) // Logger无法保证即时输出
        @Assert(String.fromUtf8(readToEnd(out)).contains("<200=internalSend key={0} message={1} token={2}"), true)
    }

    @TestCase
    public func logTest2(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118", ["415d4"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        @Assert(String.fromUtf8(readToEnd(out)).contains("<200=internalSend key=415d4 message={1} token={2}"), true)
    }

    @TestCase
    public func logTest3(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118", ["415d4", "val22", "valu33333"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        @Assert(String.fromUtf8(readToEnd(out)).contains("<200=internalSend key=415d4 message=val22 token=valu33333"), true)
    }

    @TestCase
    public func logTest4(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118", ["415d4", "val22", "valu33333", "555", "sadas4564"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        @Assert(String.fromUtf8(readToEnd(out)).contains("<200=internalSend key=415d4 message=val22 token=valu33333"), true)
    }

    @TestCase
    public func logTest5(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118", None, Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("<200=internalSend key={0} message={1} token={2}"), true)
        @Assert(res.contains("Exception: ERROR"), true)
    }

    @TestCase
    public func logTest6(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118", ["415d4", "val22", "valu33333"], Exception("ERROR2"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("<200=internalSend key=415d4 message=val22 token=valu33333"), true)
        @Assert(res.contains("Exception: ERROR2"), true)
    }

    @TestCase
    public func logTest7(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.off("classname", "methodName", "601")
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let str = String.fromUtf8(readToEnd(out))
        println(str)
        let res: Bool = !str.isEmpty()
        @Assert(res, true)
    }

    @TestCase
    public func logTest8(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.off("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: Bool = !String.fromUtf8(readToEnd(out)).isEmpty()
        @Assert(res, true)
    }

    @TestCase
    public func logTest9(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.off("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: Bool = !String.fromUtf8(readToEnd(out)).isEmpty()
        @Assert(res, true)
    }
}
