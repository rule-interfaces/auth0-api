public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAclRule: Hashable, Sendable, JSON.Coded {
        public var action: Auth0.NetworkAclAction
        public var scope: Auth0.NetworkAclRule.Scope
        public var match: Auth0.NetworkAclMatch?
        public var notMatch: Auth0.NetworkAclMatch?
        public var matchAll: Bool?

        public init(action: Auth0.NetworkAclAction, scope: Auth0.NetworkAclRule.Scope, match: Auth0.NetworkAclMatch? = nil, notMatch: Auth0.NetworkAclMatch? = nil, matchAll: Bool? = nil) {
            self.action = action
            self.scope = scope
            self.match = match
            self.notMatch = notMatch
            self.matchAll = matchAll
        }
    }
}

extension Auth0.NetworkAclRule.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "management": .management
            case "authentication": .authentication
            case "tenant": .tenant
            case "dynamic_client_registration": .dynamicClientRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .management: "management"
        case .authentication: "authentication"
        case .tenant: "tenant"
        case .dynamicClientRegistration: "dynamic_client_registration"
        case .other(let value): value
        }
    }
}

extension Auth0.NetworkAclRule {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case management
        case authentication
        case tenant
        case dynamicClientRegistration
        case other(String)
    }
}
