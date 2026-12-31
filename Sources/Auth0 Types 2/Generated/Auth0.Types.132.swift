public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupApiKey: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupApiKey.TypeValue
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
            self.type = .apiKey
        }

        private init(type: Auth0.FlowsVaultConnectioSetupApiKey.TypeValue, apiKey: String) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupApiKey.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupApiKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "API_KEY"
    }
}
