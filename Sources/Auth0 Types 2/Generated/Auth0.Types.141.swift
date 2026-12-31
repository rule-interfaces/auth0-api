public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupJwt: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupJwt.TypeValue
        public var algorithm: Auth0.FlowsVaultConnectioSetupJwt.Algorithm
        @Rest
        public var additional: [String: JSON]

        public init(algorithm: Auth0.FlowsVaultConnectioSetupJwt.Algorithm, additional: [String: JSON] = [:]) {
            self.algorithm = algorithm
            self.additional = additional
            self.type = .jwt
        }

        private init(type: Auth0.FlowsVaultConnectioSetupJwt.TypeValue, algorithm: Auth0.FlowsVaultConnectioSetupJwt.Algorithm, additional: [String: JSON]) {
            self.type = type
            self.algorithm = algorithm
            self.additional = additional
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupJwt.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupJwt.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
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
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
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

extension Auth0.FlowsVaultConnectioSetupJwt {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt = "JWT"
    }
}

extension Auth0.FlowsVaultConnectioSetupJwt {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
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
