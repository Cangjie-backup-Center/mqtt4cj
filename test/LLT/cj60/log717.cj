// EXEC: cjc %import-path %L %l %f  --test
// EXEC: ./main --no-color --no-progress
public import cangjie_tpc::mqtt4cj.mqttv3.*
public import std.unittest.*
import std.unittest.testmacro.*
public import std.time.*
public import std.collection.*
public import std.io.*
public import std.math.*
public import std.sync.*
public import std.net.*
public import std.console.*
internal import stdx.log.*
internal import stdx.logger.*

@Test
public func t1(): Unit {
    let log = SimpleLogger(ByteBuffer())
    println(log.level)
    log.level = LogLevel.ALL
    println(log.level)
}
