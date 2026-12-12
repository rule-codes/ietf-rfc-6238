#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_6238
    import Testing

    extension Allocations {
        static let totp = try! IETF.RFC.`6238`.TOTP(secret: Array("12345678901234567890".utf8))

        @Test
        func `TOTP.counter(at:) divides the elapsed time`() {
            Self.record("IETF.RFC.`6238`.TOTP.counter(at:)", expected: 0) {
                Benchmark.consume(try? Self.totp.counter(at: 59))
            }
        }

        @Test
        func `TOTP.secondsRemaining(at:) reads the time step`() {
            Self.record("IETF.RFC.`6238`.TOTP.secondsRemaining(at:)", expected: 0) {
                Benchmark.consume(try? Self.totp.secondsRemaining(at: 59))
            }
        }

        @Test
        func `TOTP.code(at:) formats one code`() {
            Self.record("IETF.RFC.`6238`.TOTP.code(at:)", expected: 12) {
                Benchmark.consume(try? Self.totp.code(at: 59))
            }
        }

        @Test
        func `TOTP.validate(_:at:window:) compares the codes of the window`() {
            Self.record("IETF.RFC.`6238`.TOTP.validate(_:at:window:)", expected: 36) {
                Benchmark.consume(try? Self.totp.validate("287082", at: 59))
            }
        }
    }
#endif
