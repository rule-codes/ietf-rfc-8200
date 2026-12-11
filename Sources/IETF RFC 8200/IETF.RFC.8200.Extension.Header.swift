import Binary
import Byte

extension IETF.RFC.`8200`.Extension {
    @frozen public struct Header: Sendable, Hashable {
        public let nextHeader: IETF.RFC.`8200`.NextHeader

        public let headerLength: UInt8
    }
}

extension IETF.RFC.`8200`.Extension.Header {
    public var lengthInBytes: Int {
        (Int(headerLength) + 1) * 8
    }
}
