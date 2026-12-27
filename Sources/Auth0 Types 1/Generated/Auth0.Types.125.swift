public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var apiBehavior: Auth0.ConnectionPasswordAuthenticationMethod.ApiBehavior?
        public var signupBehavior: Auth0.ConnectionPasswordAuthenticationMethod.SignupBehavior?

        public init(
            enabled: Bool? = nil,
            apiBehavior: Auth0.ConnectionPasswordAuthenticationMethod.ApiBehavior? = nil,
            signupBehavior: Auth0.ConnectionPasswordAuthenticationMethod.SignupBehavior? = nil
        ) {
            self.enabled = enabled
            self.apiBehavior = apiBehavior
            self.signupBehavior = signupBehavior
        }
    }
}

extension Auth0.ConnectionPasswordAuthenticationMethod.ApiBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "optional": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .optional: "optional"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordAuthenticationMethod.SignupBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordAuthenticationMethod {
    public enum ApiBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case optional
        case other(String)
    }
}

extension Auth0.ConnectionPasswordAuthenticationMethod {
    public enum SignupBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}
