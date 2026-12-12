public import Binary
public import Byte

extension IETF.RFC.`8200` {
    @frozen public enum Extension {}
}

extension IETF.RFC.`8200`.Extension {
}

extension IETF.RFC.`8200`.Extension {
}

extension IETF.RFC.`8200`.Extension.Fragment: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ fragment: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(IETF.RFC.`8200`.NextHeader.octet(fragment.nextHeader))

        buffer.append(Byte(0))

        var offsetFlags = fragment.fragmentOffset << 3
        if fragment.moreFragments {
            offsetFlags |= 0x0001
        }
        buffer.append(Byte(UInt8(truncatingIfNeeded: offsetFlags >> 8)))
        buffer.append(Byte(UInt8(truncatingIfNeeded: offsetFlags)))

        let identification = fragment.identification
        buffer.append(Byte(UInt8(truncatingIfNeeded: identification >> 24)))
        buffer.append(Byte(UInt8(truncatingIfNeeded: identification >> 16)))
        buffer.append(Byte(UInt8(truncatingIfNeeded: identification >> 8)))
        buffer.append(Byte(UInt8(truncatingIfNeeded: identification)))
    }
}
