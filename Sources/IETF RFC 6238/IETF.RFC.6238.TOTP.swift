public import Cardinal

extension IETF.RFC.`6238` {

    public struct TOTP: Sendable {

        public let hotp: IETF.RFC.`4226`.HOTP

        public let algorithm: Algorithm

        public let timeStep: UInt64

        public let t0: Int64

        public init(
            secret: [UInt8],
            timeStep: UInt64 = 30,
            digits: Cardinal = 6,
            algorithm: Algorithm = .sha1,
            t0: Int64 = 0
        ) throws(IETF.RFC.`6238`.Error) {
            try self.init(secret: secret, timeStep: timeStep, length: Int(clamping: digits), algorithm: algorithm, t0: t0)
        }

        @available(
            *,
            deprecated,
            message: "rewrite: .init(secret: $0, timeStep: $1, digits: Cardinal(UInt(bitPattern: $2)), algorithm: $3, t0: $4)"
        )
        @_disfavoredOverload
        public init(
            secret: [UInt8],
            timeStep: UInt64,
            digits: Int,
            algorithm: Algorithm,
            t0: Int64
        ) throws(IETF.RFC.`6238`.Error) {
            try self.init(secret: secret, timeStep: timeStep, length: digits, algorithm: algorithm, t0: t0)
        }

        private init(
            secret: [UInt8],
            timeStep: UInt64,
            length: Int,
            algorithm: Algorithm,
            t0: Int64
        ) throws(IETF.RFC.`6238`.Error) {
            guard timeStep > 0 else { throw .timeStep }
            do throws(IETF.RFC.`4226`.Error) {
                self.hotp = try IETF.RFC.`4226`.HOTP.init(secret: secret, digits: Cardinal(UInt(clamping: length)), hash: algorithm.hash)
            } catch {
                throw .hotp(error)
            }
            self.algorithm = algorithm
            self.timeStep = timeStep
            self.t0 = t0
        }
    }
}

extension IETF.RFC.`6238`.TOTP {

    public func counter(at time: Int64) throws(IETF.RFC.`6238`.Error) -> UInt64 {
        guard time >= t0 else { throw .beforeT0(time) }
        let elapsed = UInt64(bitPattern: time &- t0)
        return elapsed / timeStep
    }

    public func code(at time: Int64) throws(IETF.RFC.`6238`.Error) -> String {
        hotp.code(counter: try counter(at: time))
    }

    public func validate(_ code: String, at time: Int64, window: UInt64 = 1) throws(IETF.RFC.`6238`.Error) -> UInt64? {
        let current = try counter(at: time)
        let first = current >= window ? current - window : 0
        let span = current - first + (UInt64.max - current >= window ? window : UInt64.max - current)
        return hotp.validate(code, counter: first, lookAhead: span)
    }

    public func secondsRemaining(at time: Int64) throws(IETF.RFC.`6238`.Error) -> UInt64 {
        guard time >= t0 else { throw .beforeT0(time) }
        let elapsed = UInt64(bitPattern: time &- t0)
        return timeStep - elapsed % timeStep
    }
}
