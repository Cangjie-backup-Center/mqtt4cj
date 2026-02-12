// DEPENDENCE: log.cj
// EXEC: cjc %import-path %L %l %f log.cj
// EXEC: ./main --no-color --no-progress
import cangjie_tpc::mqtt4cj.mqttv3
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import stdx.log.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*

main(): Int64 {
    let test = logTest()
    test.logTest10()
    test.logTest11()
    test.logTest12()
    test.logTest13()
    test.logTest14()
    test.logTest15()
    test.logTest16()
    test.logTest17()
    test.logTest18()
    test.logTest19()
    test.logTest20()
    test.logTest21()
    test.logTest22()
    test.logTest23()
    return 0
}

@Test
public class logTest {
    @TestCase
    public func logTest10(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.error("classname", "methodName", "601")
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key={0} message={1}"), true)
    }

    @TestCase
    public func logTest11(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.error("classname", "methodName", "601", ["415d4", "val22", "valu33333"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
    }

    @TestCase
    public func logTest12(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.error("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
        @Assert(res.contains("Exception: ERROR"), true)
    }

    @TestCase
    public func logTest13(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.warn("classname", "methodName", "601")
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key={0} message={1}"), true)
    }

    @TestCase
    public func logTest14(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.warn("classname", "methodName", "601", ["415d4", "val22", "valu33333"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
    }

    @TestCase
    public func logTest15(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.warn("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
        @Assert(res.contains("Exception: ERROR"), true)
    }

    @TestCase
    public func logTest16(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        // @Assert(log.isLoggable(mqttv3.IMqttLogger.DEBUG), false)
        log.level = LogLevel.DEBUG
        @Assert(log.isLoggable(mqttv3.IMqttLogger.DEBUG), true)
        log.debug("classname", "methodName", "601")
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key={0} message={1}"), true)
    }

    @TestCase
    public func logTest17(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.level = LogLevel.DEBUG
        log.debug("classname", "methodName", "601", ["415d4", "val22", "valu33333"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
    }

    @TestCase
    public func logTest18(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.level = LogLevel.DEBUG
        log.setOutput(out)
        log.debug("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
        @Assert(res.contains("Exception: ERROR"), true)
    }

    @TestCase
    public func logTest19(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.level = LogLevel.ALL
        log.trace("classname", "methodName", "601")
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        let sys = getGlobalLogger([("", "")])
        // sys.level = LogLevel.ALL
        println("<${log.level} ${sys.level} ${TypeInfo.of(sys)} ${refEq(sys,logger)}>")
        @Assert(res.contains("key={0} message={1}"), true)
    }

    @TestCase
    public func logTest20(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.level = LogLevel.ALL
        log.trace("classname", "methodName", "601", ["415d4", "val22", "valu33333"])
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
    }

    @TestCase
    public func logTest21(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.level = LogLevel.ALL
        log.trace("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("key=415d4 message=val22"), true)
        @Assert(res.contains("Exception: ERROR"), true)
    }

    @TestCase
    public func logTest22(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.level = LogLevel.ALL
        log.setResourceName("resourcename")
        log.trace("classname", "methodName", "601", ["415d4", "val22", "valu33333"], Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("resourcename"), true)
    }

    @TestCase
    public func logTest23(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        var res = log.formatMessage("601", ["ased", "qwe"])
        @Assert(res, "key={0} message={1}")
    }
}
