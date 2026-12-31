public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerSubjectTypeAuthorizationUser: Hashable, Sendable, JSON.Coded {
        public var policy: Auth0.ResourceServerSubjectTypeAuthorizationUser.Policy?
        @Rest
        public var additional: [String: JSON]

        public init(policy: Auth0.ResourceServerSubjectTypeAuthorizationUser.Policy? = nil, additional: [String: JSON] = [:]) {
            self.policy = policy
            self.additional = additional
        }
    }
}

extension Auth0.ResourceServerSubjectTypeAuthorizationUser.Policy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow_all": .allowAll
            case "deny_all": .denyAll
            case "require_client_grant": .requireClientGrant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "allow_all"
        case .denyAll: "deny_all"
        case .requireClientGrant: "require_client_grant"
        case .other(let value): value
        }
    }
}

extension Auth0.ResourceServerSubjectTypeAuthorizationUser {
    public enum Policy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case requireClientGrant
        case other(String)
    }
}
