public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectionHttpBasicAuthSetup: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectionHttpBasicAuthSetup.TypeValue
        public var username: String
        public var password: String?

        public init(username: String, password: String? = nil) {
            self.username = username
            self.password = password
            self.type = .basicAuth
        }

        private init(type: Auth0.FlowsVaultConnectionHttpBasicAuthSetup.TypeValue, username: String, password: String?) {
            self.type = type
            self.username = username
            self.password = password
        }
    }
}

extension Auth0.FlowsVaultConnectionHttpBasicAuthSetup.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectionHttpBasicAuthSetup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basicAuth = "BASIC_AUTH"
    }
}
