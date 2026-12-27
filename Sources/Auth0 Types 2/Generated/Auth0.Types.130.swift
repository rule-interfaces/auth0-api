public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupApiKeyWithBaseUrl: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl.TypeValue
        public var apiKey: String
        public var baseUrl: String

        public init(apiKey: String, baseUrl: String) {
            self.apiKey = apiKey
            self.baseUrl = baseUrl
            self.type = .apiKey
        }

        private init(type: Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl.TypeValue, apiKey: String, baseUrl: String) {
            self.type = type
            self.apiKey = apiKey
            self.baseUrl = baseUrl
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "API_KEY"
    }
}
