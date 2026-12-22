#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_4291
    import IETF_RFC_8200
    import Testing

    extension Allocations {

        // CEILING: Serializing appends forty bytes to the caller's buffer. The one allocation is that buffer's
        //   growth, and the result holds it.
        @Test
        func `Header.serialize(_:into:) allocates only the grown buffer`() {
            let header = IETF.RFC.`8200`.Header(
                payloadLength: 0,
                nextHeader: .tcp,
                hopLimit: 64,
                source: .loopback,
                destination: .loopback
            )
            let empty: [Byte] = []
            Self.record("IETF.RFC.`8200`.Header.serialize(_:into:)", expected: 1) {
                var buffer = empty
                IETF.RFC.`8200`.Header.serialize(header, into: &buffer)
                Benchmark.consume(buffer.count)
            }
        }
    }
#endif
