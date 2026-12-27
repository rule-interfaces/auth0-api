import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomSigningKeyJWK: Hashable, Sendable, JSON.Coded {
        public var kty: Auth0.CustomSigningKeyJWK.Kty
        public var kid: String?
        public var use: String?
        public var keyOps: [String]?
        public var alg: Auth0.CustomSigningKeyJWK.Alg?
        public var n: String?
        public var e: String?
        public var crv: Auth0.CustomSigningKeyJWK.Crv?
        public var x: String?
        public var y: String?
        public var x5u: String?
        public var x5c: [String]?
        public var x5t: String?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(
            kty: Auth0.CustomSigningKeyJWK.Kty,
            kid: String? = nil,
            use: String? = nil,
            keyOps: [String]? = nil,
            alg: Auth0.CustomSigningKeyJWK.Alg? = nil,
            n: String? = nil,
            e: String? = nil,
            crv: Auth0.CustomSigningKeyJWK.Crv? = nil,
            x: String? = nil,
            y: String? = nil,
            x5u: String? = nil,
            x5c: [String]? = nil,
            x5t: String? = nil,
            x5tS256: String? = nil
        ) {
            self.kty = kty
            self.kid = kid
            self.use = use
            self.keyOps = keyOps
            self.alg = alg
            self.n = n
            self.e = e
            self.crv = crv
            self.x = x
            self.y = y
            self.x5u = x5u
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
        }
    }
}

extension Auth0.CustomSigningKeyJWK.Kty {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EC": .ec
            case "RSA": .rsa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ec: "EC"
        case .rsa: "RSA"
        case .other(let value): value
        }
    }
}

extension Auth0.CustomSigningKeyJWK.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .other(let value): value
        }
    }
}

extension Auth0.CustomSigningKeyJWK.Crv {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "P-256": .p256
            case "P-384": .p384
            case "P-521": .p521
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .p256: "P-256"
        case .p384: "P-384"
        case .p521: "P-521"
        case .other(let value): value
        }
    }
}

extension Auth0.CustomSigningKeyJWK {
    public enum Kty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ec
        case rsa
        case other(String)
    }
}

extension Auth0.CustomSigningKeyJWK {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case rs512
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case other(String)
    }
}

extension Auth0.CustomSigningKeyJWK {
    public enum Crv: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case p256
        case p384
        case p521
        case other(String)
    }
}
