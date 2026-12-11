import Binary
import Byte

extension IETF.RFC.`8200`.Extension {
    @frozen public struct Fragment: Sendable, Hashable {
        public let nextHeader: IETF.RFC.`8200`.NextHeader

        public let fragmentOffset: UInt16

        public let moreFragments: Bool

        public let identification: UInt32

        public init(
            nextHeader: IETF.RFC.`8200`.NextHeader,
            fragmentOffset: UInt16,
            moreFragments: Bool,
            identification: UInt32
        ) {
            self.nextHeader = nextHeader
            self.fragmentOffset = fragmentOffset & 0x1FFF
            self.moreFragments = moreFragments
            self.identification = identification
        }
    }
}
