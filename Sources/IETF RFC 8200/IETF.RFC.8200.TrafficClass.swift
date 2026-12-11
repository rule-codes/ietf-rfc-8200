extension IETF.RFC.`8200` {
    @frozen public struct TrafficClass: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init(dscp: UInt8, ecn: UInt8) {
            self.rawValue = ((dscp & 0x3F) << 2) | (ecn & 0x03)
        }
    }
}

extension IETF.RFC.`8200`.TrafficClass {
    public var dscp: UInt8 {
        (rawValue >> 2) & 0x3F
    }

    public var ecn: UInt8 {
        rawValue & 0x03
    }

    public static let `default` = Self(rawValue: 0)

    public static let cs0 = Self(dscp: 0, ecn: 0)

    public static let cs1 = Self(dscp: 8, ecn: 0)

    public static let cs2 = Self(dscp: 16, ecn: 0)

    public static let cs3 = Self(dscp: 24, ecn: 0)

    public static let cs4 = Self(dscp: 32, ecn: 0)

    public static let cs5 = Self(dscp: 40, ecn: 0)

    public static let cs6 = Self(dscp: 48, ecn: 0)

    public static let cs7 = Self(dscp: 56, ecn: 0)

    public static let ef = Self(dscp: 46, ecn: 0)

    public static let notECT: UInt8 = 0

    public static let ect0: UInt8 = 2

    public static let ect1: UInt8 = 1

    public static let ce: UInt8 = 3
}

extension IETF.RFC.`8200`.TrafficClass {
    static func nibbles(_ trafficClass: Self) -> (high: UInt8, low: UInt8) {
        (trafficClass.rawValue >> 4, trafficClass.rawValue & 0x0F)
    }
}
