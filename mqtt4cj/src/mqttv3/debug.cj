package mqtt4cj.mqttv3

import std.collection.fold

/**
 * 打印报错的堆栈信息。
 *
 * @param throwable 异常。
 * @return 打印的堆栈信息。
 */
public func getStackTrace(throwable: Exception): String {
    let sb = StringBuilder(throwable.toString())
    throwable.getStackTrace() |> fold<StackTraceElement, StringBuilder>(sb) {
        sb, element =>
            sb.append(
                """

    at ${element.declaringClass}.${element.methodName} ${element.fileName}:${element.lineNumber}""")
            sb
    }
    //    match (throwable) {
    //        case e: ExceptionExt => sb.append("\n${e.getCauseStackTrace()}")
    //        case _ => ()
    //    }
    sb.toString()
}
