public import Binary
public import Byte
public import IETF_RFC_4291

extension IETF.RFC.`8200` {
    @frozen public struct Header: Sendable, Hashable {
        public let trafficClass: TrafficClass

        public let flowLabel: FlowLabel

        public let payloadLength: UInt16

        public let nextHeader: NextHeader

        public let hopLimit: UInt8

        public let source: IETF.RFC.`4291`.IPv6.Address

        public let destination: IETF.RFC.`4291`.IPv6.Address

        public init(
            trafficClass: TrafficClass = .default,
            flowLabel: FlowLabel = .zero,
            payloadLength: UInt16,
            nextHeader: NextHeader,
            hopLimit: UInt8,
            source: IETF.RFC.`4291`.IPv6.Address,
            destination: IETF.RFC.`4291`.IPv6.Address
        ) {
            self.trafficClass = trafficClass
            self.flowLabel = flowLabel
            self.payloadLength = payloadLength
            self.nextHeader = nextHeader
            self.hopLimit = hopLimit
            self.source = source
            self.destination = destination
        }
    }
}

extension IETF.RFC.`8200`.Header: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ header: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.reserveCapacity(buffer.count + 40)

        let version: UInt8 = 6
        let tc = IETF.RFC.`8200`.TrafficClass.nibbles(header.trafficClass)
        let fl = IETF.RFC.`8200`.FlowLabel.octets(header.flowLabel)

        buffer.append(Byte((version << 4) | tc.high))

        buffer.append(Byte((tc.low << 4) | fl.0))

        buffer.append(Byte(fl.1))
        buffer.append(Byte(fl.2))

        buffer.append(Byte(UInt8(truncatingIfNeeded: header.payloadLength >> 8)))
        buffer.append(Byte(UInt8(truncatingIfNeeded: header.payloadLength)))

        buffer.append(IETF.RFC.`8200`.NextHeader.octet(header.nextHeader))

        buffer.append(Byte(header.hopLimit))

        IETF.RFC.`4291`.IPv6.Address.serialize(header.source, into: &buffer)

        IETF.RFC.`4291`.IPv6.Address.serialize(header.destination, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        guard bytes.count >= 40 else {
            throw Error.invalidLength(bytes.count)
        }

        let octets = Array(bytes.prefix(40))

        let byte0 = octets[0].bitPattern
        let byte1 = octets[1].bitPattern
        let byte2 = octets[2].bitPattern
        let byte3 = octets[3].bitPattern

        let version = (byte0 >> 4) & 0x0F
        guard version == 6 else {
            throw Error.invalidVersion(version)
        }

        let tc = ((byte0 & 0x0F) << 4) | ((byte1 >> 4) & 0x0F)
        self.trafficClass = IETF.RFC.`8200`.TrafficClass(rawValue: tc)

        let fl = (UInt32(byte1 & 0x0F) << 16) | (UInt32(byte2) << 8) | UInt32(byte3)
        self.flowLabel = IETF.RFC.`8200`.FlowLabel(rawValue: fl)

        let pl0 = octets[4].bitPattern
        let pl1 = octets[5].bitPattern
        self.payloadLength = (UInt16(pl0) << 8) | UInt16(pl1)

        self.nextHeader = IETF.RFC.`8200`.NextHeader(rawValue: octets[6].bitPattern)

        self.hopLimit = octets[7].bitPattern

        let sourceBytes = Array(octets[8..<24])
        do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
            self.source = try IETF.RFC.`4291`.IPv6.Address(binary: sourceBytes)
        } catch {
            throw Error.invalidSourceAddress(error)
        }

        let destBytes = Array(octets[24..<40])
        do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
            self.destination = try IETF.RFC.`4291`.IPv6.Address(binary: destBytes)
        } catch {
            throw Error.invalidDestinationAddress(error)
        }
    }
}
