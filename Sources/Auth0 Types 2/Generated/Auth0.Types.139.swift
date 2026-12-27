public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectionHttpOauthClientCredentialsSetup: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup.TypeValue
        public var clientId: String
        public var clientSecret: String
        public var tokenEndpoint: String
        public var audience: String?
        public var resource: String?
        public var scope: String?

        public init(clientId: String, clientSecret: String, tokenEndpoint: String, audience: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenEndpoint = tokenEndpoint
            self.audience = audience
            self.resource = resource
            self.scope = scope
            self.type = .oauthClientCredentials
        }

        private init(
            type: Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup.TypeValue,
            clientId: String,
            clientSecret: String,
            tokenEndpoint: String,
            audience: String?,
            resource: String?,
            scope: String?
        ) {
            self.type = type
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenEndpoint = tokenEndpoint
            self.audience = audience
            self.resource = resource
            self.scope = scope
        }
    }
}

extension Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthClientCredentials = "OAUTH_CLIENT_CREDENTIALS"
    }
}
