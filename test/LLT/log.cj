import stdx.log.*
import stdx.logger.*
import std.process.*
import std.time.*
import std.collection.*
internal import std.reflect.*

class MyLogger <: Logger {
    init() {
        setGlobalLogger(this)
        Process.current.atExit {=> this.close()}
    }
    let myLogWriter = MyLogWriter()
    public override func close() {}
    public override func isClosed() {
        false
    }
    public override func log(record: LogRecord): Unit {
        myLogWriter.writeString("${record.time.format("HH:mm:ss")} ${record.level} ${record.message} ")
        for (tup in record.attrs) {
            myLogWriter.writeString("${tup[0]} : ")
            myLogWriter.writeValue(tup[1])
        }
    }
    public override func withAttrs(attrs: Array<Attr>) {
        this
    }
    public var _level: LogLevel = LogLevel.ALL
    public mut override prop level: LogLevel {
        get() {
            _level
        }
        set(v) {
            _level = v
        }
    }
}

class MyLogWriter <: LogWriter {
    public func endArray(): Unit {}
    public func endObject(): Unit {}
    public func startArray(): Unit {}
    public func startObject(): Unit {}
    public func writeBool(v: Bool): Unit {}
    public func writeDateTime(v: DateTime): Unit {}
    public func writeDuration(v: Duration): Unit {}
    public func writeException(v: Exception): Unit {
        writeString(ExceptionUtil.getStackTrace(v))
    }
    public func writeFloat(v: Float64): Unit {}
    public func writeInt(v: Int64): Unit {}
    public func writeKey(v: String): Unit {}
    public func writeNone(): Unit {}
    public func writeString(v: String): Unit {
        println(v)
    }
    public func writeUInt(v: UInt64): Unit {}
    public func writeValue(v: LogValue): Unit {
        v.writeTo(this)
    }
}

let logger = MyLogger()

public class ExceptionUtil {
    /**
     * 打印报错的堆栈信息。
     *
     * @param throwable 异常。
     * @return 打印的堆栈信息。
     */
    public static func getStackTrace(throwable: Exception): String {
        let sb = StringBuilder(throwable.toString())
        throwable.getStackTrace() |>
            fold<StackTraceElement, StringBuilder>(sb) {
            sb, element =>
            sb.append(
                """

    at ${element.declaringClass}.${element.methodName} ${element.fileName}:${element.lineNumber}"""
            )
            sb
        }
        match (throwable) {
            case e: ExceptionExt => sb.append("\n${e.getCauseStackTrace()}")
            case _ => ()
        }
        sb.toString()
    }
}
public abstract class ExceptionExt <: Exception {
    protected var cause: ?Exception = None
    protected init() {}
    protected init(cause: Exception) {
        this(cause.message, cause)
    }
    protected init(message: String, cause: ?Exception) {
        super(message)
        this.cause = cause
    }
    /* 获取原始异常 */
    public open func getCause(): ?Exception {
        return this.cause
    }
    /* 获取原始异常的堆栈信息 */
    public func getCauseStackTrace(): String {
        if (let Some(e) <- cause) {
            "cause by: " + ExceptionUtil.getStackTrace(e)
        } else {
            ""
        }
    }
}