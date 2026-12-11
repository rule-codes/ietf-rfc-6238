extension IETF.RFC.`6238` {

    public enum Error: Swift.Error, Sendable, Equatable {

        case hotp(IETF.RFC.`4226`.Error)

        case timeStep

        case beforeT0(Int64)
    }
}
