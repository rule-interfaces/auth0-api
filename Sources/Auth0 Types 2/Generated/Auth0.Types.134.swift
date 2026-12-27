public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupSecretApiKey: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupSecretApiKey.TypeValue
        public var secretKey: String

        public init(secretKey: String) {
            self.secretKey = secretKey
            self.type = .apiKey
        }

        private init(type: Auth0.FlowsVaultConnectioSetupSecretApiKey.TypeValue, secretKey: String) {
            self.type = type
            self.secretKey = secretKey
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupSecretApiKey.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupSecretApiKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "API_KEY"
    }
}
