public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupToken: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupToken.TypeValue
        public var token: String

        public init(token: String) {
            self.token = token
            self.type = .token
        }

        private init(type: Auth0.FlowsVaultConnectioSetupToken.TypeValue, token: String) {
            self.type = type
            self.token = token
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupToken.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token = "TOKEN"
    }
}
