// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import stdx.log.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.io.*
import stdx.logger.*
import std.env.*

let a={=>
    let log = SimpleLogger(getStdOut())
    log.level=LogLevel.ALL
    setGlobalLogger(log)
    1
}()

/*
main() {
    let ccc = Test_FeatureApi01()
    ccc.execute()
    ccc.printResult()
    0
}
*/
@Test
public class Test_FeatureApi01 {
    @TestCase
    public func testFeatureApi01(): Unit {
        let log = LoggerFactory.getLogger(MQTT_CLIENT_MSG_CAT, "logTest")
        let out: ByteBuffer = ByteBuffer()
        log.setOutput(out)
        log.info("classname", "methodName", "118", None, Exception("ERROR"))
        sleep(Duration.millisecond) // Logger无法保证即时输出
        let res: String = String.fromUtf8(readToEnd(out))
        @Assert(res.contains("<200=internalSend key={0} message={1} token={2}"), true)
        @Assert(res.contains("Exception: ERROR"), true)
    }
}