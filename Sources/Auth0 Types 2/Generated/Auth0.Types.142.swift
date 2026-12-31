public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupMailjetApiKey: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupMailjetApiKey.TypeValue
        public var apiKey: String
        public var secretKey: String

        public init(apiKey: String, secretKey: String) {
            self.apiKey = apiKey
            self.secretKey = secretKey
            self.type = .apiKey
        }

        private init(type: Auth0.FlowsVaultConnectioSetupMailjetApiKey.TypeValue, apiKey: String, secretKey: String) {
            self.type = type
            self.apiKey = apiKey
            self.secretKey = secretKey
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupMailjetApiKey.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupMailjetApiKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "API_KEY"
    }
}
