extension IETF.RFC.`6238` {

    public enum Error: Swift.Error, Equatable {

        case hotp(IETF.RFC.`4226`.Error)

        case timeStep

        case beforeT0(Int64)
    }
}

extension IETF.RFC.`6238`.Error: Swift.Hashable {}

extension IETF.RFC.`6238`.Error {

    static func hotp<Value>(
        _ body: () throws(IETF.RFC.`4226`.Error) -> Value
    ) throws(IETF.RFC.`6238`.Error) -> Value {
        do throws(IETF.RFC.`4226`.Error) {
            return try body()
        } catch {
            throw .hotp(error)
        }
    }
}
