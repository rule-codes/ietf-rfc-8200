public import IETF_RFC

extension IETF.RFC {
    @frozen public enum `8200` {}
}

extension IETF.RFC.`8200` {
    public static let version: UInt8 = 6

    public static let headerSize: Int = 40
}
