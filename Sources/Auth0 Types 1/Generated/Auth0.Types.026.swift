public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionKey: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var cert: String
        public var fingerprint: String
        public var thumbprint: String
        public var pkcs: String?
        public var current: Bool?
        public var next: Bool?
        public var previous: Bool?
        public var currentSince: String?
        public var algorithm: String?
        public var keyUse: Auth0.ConnectionKey.KeyUse?
        public var subjectDn: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            kid: String,
            cert: String,
            fingerprint: String,
            thumbprint: String,
            pkcs: String? = nil,
            current: Bool? = nil,
            next: Bool? = nil,
            previous: Bool? = nil,
            currentSince: String? = nil,
            algorithm: String? = nil,
            keyUse: Auth0.ConnectionKey.KeyUse? = nil,
            subjectDn: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.kid = kid
            self.cert = cert
            self.fingerprint = fingerprint
            self.thumbprint = thumbprint
            self.pkcs = pkcs
            self.current = current
            self.next = next
            self.previous = previous
            self.currentSince = currentSince
            self.algorithm = algorithm
            self.keyUse = keyUse
            self.subjectDn = subjectDn
            self.additional = additional
        }
    }
}

extension Auth0.ConnectionKey.KeyUse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encryption": .encryption
            case "signing": .signing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encryption: "encryption"
        case .signing: "signing"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionKey {
    public enum KeyUse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encryption
        case signing
        case other(String)
    }
}
