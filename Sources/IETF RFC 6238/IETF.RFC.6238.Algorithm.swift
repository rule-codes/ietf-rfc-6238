extension IETF.RFC.`6238` {

    public enum Algorithm: String, Sendable, Hashable, CaseIterable {
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case sha512 = "SHA512"
    }
}

extension IETF.RFC.`6238`.Algorithm {

    public var hash: IETF.RFC.`2104`.Hash {
        switch self {
        case .sha1: .sha1
        case .sha256: .sha256
        case .sha512: .sha512
        }
    }
}
