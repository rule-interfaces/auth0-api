public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerTokenEncryptionKey: Hashable, Sendable, JSON.Coded {
        public var alg: Auth0.ResourceServerTokenEncryptionKey.Alg
        public var pem: String
        public var name: String?
        public var kid: String?

        public init(alg: Auth0.ResourceServerTokenEncryptionKey.Alg, pem: String, name: String? = nil, kid: String? = nil) {
            self.alg = alg
            self.pem = pem
            self.name = name
            self.kid = kid
        }
    }
}

extension Auth0.ResourceServerTokenEncryptionKey.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA-OAEP-384": .rsaOaep384
            case "RSA-OAEP-512": .rsaOaep512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsaOaep384: "RSA-OAEP-384"
        case .rsaOaep512: "RSA-OAEP-512"
        case .other(let value): value
        }
    }
}

extension Auth0.ResourceServerTokenEncryptionKey {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case rsaOaep384
        case rsaOaep512
        case other(String)
    }
}
