extension IETF.RFC.`8200` {
    @frozen public struct FlowLabel: RawRepresentable, Sendable, Hashable, Codable, Comparable {
        public let rawValue: UInt32

        public init(rawValue: UInt32) {
            self.rawValue = rawValue & 0xFFFFF
        }

        init(__unchecked: Void, rawValue: UInt32) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`8200`.FlowLabel {
    public static let zero = Self(__unchecked: (), rawValue: 0)

    public static let max = Self(__unchecked: (), rawValue: 0xFFFFF)

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension IETF.RFC.`8200`.FlowLabel {
    static func octets(_ flowLabel: Self) -> (UInt8, UInt8, UInt8) {
        (
            UInt8((flowLabel.rawValue >> 16) & 0x0F),
            UInt8((flowLabel.rawValue >> 8) & 0xFF),
            UInt8(flowLabel.rawValue & 0xFF)
        )
    }
}
