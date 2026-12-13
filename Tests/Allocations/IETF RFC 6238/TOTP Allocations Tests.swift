#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_6238
    import Testing

    extension Allocations {
        static func totp() throws(IETF.RFC.`6238`.Error) -> IETF.RFC.`6238`.TOTP {
            try IETF.RFC.`6238`.TOTP(secret: Array("12345678901234567890".utf8))
        }

        @Test
        func `TOTP.counter(at:) divides the elapsed time`() throws {
            let totp = try Self.totp()
            Self.record("IETF.RFC.`6238`.TOTP.counter(at:)", expected: 0) {
                do throws(IETF.RFC.`6238`.Error) {
                    Benchmark.consume(try totp.counter(at: 59))
                } catch {}
            }
        }

        @Test
        func `TOTP.secondsRemaining(at:) reads the time step`() throws {
            let totp = try Self.totp()
            Self.record("IETF.RFC.`6238`.TOTP.secondsRemaining(at:)", expected: 0) {
                do throws(IETF.RFC.`6238`.Error) {
                    Benchmark.consume(try totp.secondsRemaining(at: 59))
                } catch {}
            }
        }

        @Test
        func `TOTP.code(at:) formats one code`() throws {
            let totp = try Self.totp()
            Self.record("IETF.RFC.`6238`.TOTP.code(at:)", expected: 12) {
                do throws(IETF.RFC.`6238`.Error) {
                    Benchmark.consume(try totp.code(at: 59))
                } catch {}
            }
        }

        @Test
        func `TOTP.validate(_:at:window:) compares the codes of the window`() throws {
            let totp = try Self.totp()
            Self.record("IETF.RFC.`6238`.TOTP.validate(_:at:window:)", expected: 36) {
                do throws(IETF.RFC.`6238`.Error) {
                    Benchmark.consume(try totp.validate("287082", at: 59))
                } catch {}
            }
        }
    }
#endif
