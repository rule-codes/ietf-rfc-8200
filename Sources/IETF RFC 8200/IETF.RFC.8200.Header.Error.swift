public import IETF_RFC_4291

extension IETF.RFC.`8200`.Header {
    @frozen public enum Error: Swift.Error, Equatable {
        case invalidLength(_ length: Int)

        case invalidVersion(_ version: UInt8)

        case invalidSourceAddress(_ underlying: IETF.RFC.`4291`.IPv6.Address.Error)

        case invalidDestinationAddress(_ underlying: IETF.RFC.`4291`.IPv6.Address.Error)
    }
}

extension IETF.RFC.`8200`.Header.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .invalidLength(let length):
            return "IPv6 header requires at least 40 bytes, got \(length)"

        case .invalidVersion(let version):
            return "Invalid IP version \(version), expected 6"

        case .invalidSourceAddress(let error):
            return "Invalid source address: \(error)"

        case .invalidDestinationAddress(let error):
            return "Invalid destination address: \(error)"
        }
    }
}

extension IETF.RFC.`8200`.Header.Error: Swift.Hashable {}
