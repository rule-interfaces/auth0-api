public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupHttpBearer: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupHttpBearer.TypeValue
        public var token: String

        public init(token: String) {
            self.token = token
            self.type = .bearer
        }

        private init(type: Auth0.FlowsVaultConnectioSetupHttpBearer.TypeValue, token: String) {
            self.type = type
            self.token = token
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupHttpBearer.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupHttpBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearer = "BEARER"
    }
}
