public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientJwtConfiguration: Hashable, Sendable, JSON.Coded {
        public var lifetimeInSeconds: Int64?
        public var secretEncoded: Bool?
        public var scopes: JSON?
        public var alg: Auth0.ClientJwtConfiguration.Alg?
        @Rest
        public var additional: [String: JSON]

        public init(lifetimeInSeconds: Int64? = nil, secretEncoded: Bool? = nil, scopes: JSON? = nil, alg: Auth0.ClientJwtConfiguration.Alg? = nil, additional: [String: JSON] = [:]) {
            self.lifetimeInSeconds = lifetimeInSeconds
            self.secretEncoded = secretEncoded
            self.scopes = scopes
            self.alg = alg
            self.additional = additional
        }
    }
}

extension Auth0.ClientJwtConfiguration.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "RS256": .rs256
            case "RS512": .rs512
            case "PS256": .ps256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .rs256: "RS256"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientJwtConfiguration {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case rs256
        case rs512
        case ps256
        case other(String)
    }
}
