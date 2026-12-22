import Byte

extension IETF.RFC.`8200` {
    @frozen public struct NextHeader: RawRepresentable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`8200`.NextHeader {
    public static let hopByHop = Self(__unchecked: (), rawValue: 0)

    public static let routing = Self(__unchecked: (), rawValue: 43)

    public static let fragment = Self(__unchecked: (), rawValue: 44)

    public static let esp = Self(__unchecked: (), rawValue: 50)

    public static let ah = Self(__unchecked: (), rawValue: 51)

    public static let destinationOptions = Self(__unchecked: (), rawValue: 60)

    public static let mobility = Self(__unchecked: (), rawValue: 135)

    public static let hip = Self(__unchecked: (), rawValue: 139)

    public static let shim6 = Self(__unchecked: (), rawValue: 140)

    public static let tcp = Self(__unchecked: (), rawValue: 6)

    public static let udp = Self(__unchecked: (), rawValue: 17)

    public static let icmpv6 = Self(__unchecked: (), rawValue: 58)

    // swift-format-ignore: DontRepeatTypeInStaticProperties
    public static let noNextHeader = Self(__unchecked: (), rawValue: 59)

    public static let gre = Self(__unchecked: (), rawValue: 47)

    public static let sctp = Self(__unchecked: (), rawValue: 132)

    public var isExtensionHeader: Bool {
        switch rawValue {
        case 0, 43, 44, 50, 51, 60, 135, 139, 140:
            return true

        default:
            return false
        }
    }

    public var isUpperLayerProtocol: Bool {
        !isExtensionHeader && rawValue != 59
    }
}

extension IETF.RFC.`8200`.NextHeader {
    static func octet(_ nextHeader: Self) -> Byte {
        Byte(nextHeader.rawValue)
    }
}
