public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupTwilioApiKey: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupTwilioApiKey.TypeValue
        public var accountId: String
        public var apiKey: String

        public init(accountId: String, apiKey: String) {
            self.accountId = accountId
            self.apiKey = apiKey
            self.type = .apiKey
        }

        private init(type: Auth0.FlowsVaultConnectioSetupTwilioApiKey.TypeValue, accountId: String, apiKey: String) {
            self.type = type
            self.accountId = accountId
            self.apiKey = apiKey
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupTwilioApiKey.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupTwilioApiKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "API_KEY"
    }
}
