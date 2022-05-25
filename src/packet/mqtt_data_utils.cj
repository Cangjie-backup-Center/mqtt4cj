package packet

public class MqttDataUtils {
    static func int16ToByteBuf(size: Int16): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.add(UInt8((size >> 8) & 0xFF))
        buf.add(UInt8((size >> 0) & 0xFF))
        return buf
    }

    static func int32ToByteBuf(size: Int32): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.add(UInt8((size >> 24) & 0xFF))
        buf.add(UInt8((size >> 16) & 0xFF))
        buf.add(UInt8((size >> 8) & 0xFF))
        buf.add(UInt8((size >> 0) & 0xFF))
        return buf
    }

    static func uInt16ToByteBuf(size: UInt16): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.add(UInt8((size >> 8) & 0xFF))
        buf.add(UInt8((size >> 0) & 0xFF))
        return buf
    }

    static func uInt32ToByteBuf(size: UInt32): ArrayList<UInt8> {
        let buf = ArrayList<UInt8>()
        buf.add(UInt8((size >> 24) & 0xFF))
        buf.add(UInt8((size >> 16) & 0xFF))
        buf.add(UInt8((size >> 8) & 0xFF))
        buf.add(UInt8((size >> 0) & 0xFF))
        return buf
    }

    static func getLengthBuf(size: Int64): ArrayList<UInt8> {
        var numBytes: Int8 = 0
        var no = size
        let buf = ArrayList<UInt8>()
        do {
            var encodedByte: UInt8 = UInt8(no % 128)
            no = no / 128
            if (no > 0) {
                encodedByte |= 0x80
            }
            buf.add(encodedByte)
            numBytes++
        } while ((no > 0) && (numBytes < 4))
        return buf
    }

    public static func readVarByteLength(buf: ArrayList<UInt8>): Int32 {
        var encodedByte: UInt8 = 0
        var value: Int32 = 0
        var count: Int32 = 0
        var multiplier: Int32 = 1
        var isNext: Bool = true
        do {
            encodedByte = buf[0]
            if (isNext) {
                buf.remove(0)
            }
            isNext = (encodedByte & 0x80) != 0
            count++
            value += (Int32(encodedByte & 0x7F) * multiplier)
            multiplier *= 128
        } while (isNext)
        return value
    }
}
