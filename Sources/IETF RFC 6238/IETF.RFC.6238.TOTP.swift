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

        private init(
            secret: [UInt8],
            timeStep: UInt64,
            length: Int,
            algorithm: Algorithm,
            t0: Int64
        ) throws(IETF.RFC.`6238`.Error) {
            guard timeStep > 0 else { throw .timeStep }
            self.hotp = try IETF.RFC.`6238`.Error.hotp { () throws(IETF.RFC.`4226`.Error) in
                try IETF.RFC.`4226`.HOTP.init(secret: secret, digits: Cardinal(UInt(clamping: length)), hash: algorithm.hash)
            }
            self.algorithm = algorithm
            self.timeStep = timeStep
            self.t0 = t0
        }
    }
}

extension IETF.RFC.`6238`.TOTP {

    private func elapsed(at time: Int64) throws(IETF.RFC.`6238`.Error) -> UInt64 {
        guard time >= t0 else { throw .beforeT0(time) }
        return UInt64(bitPattern: time &- t0)
    }

    public func counter(at time: Int64) throws(IETF.RFC.`6238`.Error) -> UInt64 {
        try elapsed(at: time) / timeStep
    }

    public func code(at time: Int64) throws(IETF.RFC.`6238`.Error) -> String {
        let counter = try counter(at: time)
        return try IETF.RFC.`6238`.Error.hotp { () throws(IETF.RFC.`4226`.Error) in try hotp.code(counter: counter) }
    }

    public func validate(_ code: String, at time: Int64, window: UInt64 = 1) throws(IETF.RFC.`6238`.Error) -> UInt64? {
        let current = try counter(at: time)
        let first = current >= window ? current - window : 0
        let (sum, overflow) = current.addingReportingOverflow(window)
        let last = overflow ? UInt64.max : sum
        return try IETF.RFC.`6238`.Error.hotp { () throws(IETF.RFC.`4226`.Error) in
            try hotp.validate(code, counter: first, lookAhead: last &- first)
        }
    }

    public func secondsRemaining(at time: Int64) throws(IETF.RFC.`6238`.Error) -> UInt64 {
        let elapsed = try elapsed(at: time)
        let spent = elapsed % timeStep
        return timeStep - spent
    }
}
