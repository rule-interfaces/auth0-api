public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupWebhook: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupWebhook.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .webhook
        }

        private init(type: Auth0.FlowsVaultConnectioSetupWebhook.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupWebhook.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupWebhook {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook = "WEBHOOK"
    }
}
