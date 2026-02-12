// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.fs.*
public import std.io.*
public import std.net.*
public import stdx.net.tls.*
import stdx.net.tls.common.*
public import std.collection.HashMap
public import std.time.{DateTime}

/*
main(): Int64 {
    let tester = TestTools()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
}
*/

@Test
public class TestTools {
    @TestCase
    public func test01(): Unit {
        var flag = 0
        var mb = MultiByteInteger(1,2)
        flag = mb.getEncodedLength()
        @Assert(flag, 2)
    }
}
