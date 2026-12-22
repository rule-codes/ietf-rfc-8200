import Binary
import Byte

extension IETF.RFC.`8200`.Extension {
    @frozen public struct Header: Hashable {
        public let nextHeader: IETF.RFC.`8200`.NextHeader

        public let headerLength: UInt8
    }
}
