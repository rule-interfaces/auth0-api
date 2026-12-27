public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CimdMappedClientFields: Hashable, Sendable, JSON.Coded {
        public var externalClientId: String?
        public var name: String?
        public var appType: String?
        public var callbacks: [String]?
        public var logoUri: String?
        public var description: String?
        public var grantTypes: [String]?
        public var tokenEndpointAuthMethod: String?
        public var jwksUri: String?
        public var clientAuthenticationMethods: Auth0.CimdMappedClientAuthenticationMethods?
        @Rest
        public var additional: [String: JSON]

        public init(
            externalClientId: String? = nil,
            name: String? = nil,
            appType: String? = nil,
            callbacks: [String]? = nil,
            logoUri: String? = nil,
            description: String? = nil,
            grantTypes: [String]? = nil,
            tokenEndpointAuthMethod: String? = nil,
            jwksUri: String? = nil,
            clientAuthenticationMethods: Auth0.CimdMappedClientAuthenticationMethods? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.externalClientId = externalClientId
            self.name = name
            self.appType = appType
            self.callbacks = callbacks
            self.logoUri = logoUri
            self.description = description
            self.grantTypes = grantTypes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.jwksUri = jwksUri
            self.clientAuthenticationMethods = clientAuthenticationMethods
            self.additional = additional
        }
    }
}
