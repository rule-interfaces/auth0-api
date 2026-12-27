public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupOauthApp: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupOauthApp.TypeValue
        public var clientId: String
        public var clientSecret: String
        public var domain: String
        public var audience: String?

        public init(clientId: String, clientSecret: String, domain: String, audience: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.domain = domain
            self.audience = audience
            self.type = .oauthApp
        }

        private init(type: Auth0.FlowsVaultConnectioSetupOauthApp.TypeValue, clientId: String, clientSecret: String, domain: String, audience: String?) {
            self.type = type
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.domain = domain
            self.audience = audience
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupOauthApp.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupOauthApp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthApp = "OAUTH_APP"
    }
}
