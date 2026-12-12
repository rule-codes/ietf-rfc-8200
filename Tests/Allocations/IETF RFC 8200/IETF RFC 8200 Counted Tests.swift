#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_8200
    import Testing

    extension Allocations {
        @Test
        func `Header.Error.description builds its message`() {
            Self.record("IETF.RFC.`8200`.Header.Error.description", expected: 2) {
                Benchmark.consume(IETF.RFC.`8200`.Header.Error.invalidLength(1).description)
            }
        }
    }
#endif
