import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSAPAPI: Hashable, Sendable, JSON.Coded {
        public var clientid: String?
        @Named("usernameAttribute")
        public var usernameAttribute: String?
        @Named("tokenEndpointUrl")
        public var tokenEndpointUrl: String?
        public var scope: String?
        @Named("servicePassword")
        public var servicePassword: String?
        @Named("nameIdentifierFormat")
        public var nameIdentifierFormat: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            clientid: String? = nil,
            usernameAttribute: String? = nil,
            tokenEndpointUrl: String? = nil,
            scope: String? = nil,
            servicePassword: String? = nil,
            nameIdentifierFormat: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.clientid = clientid
            self.usernameAttribute = usernameAttribute
            self.tokenEndpointUrl = tokenEndpointUrl
            self.scope = scope
            self.servicePassword = servicePassword
            self.nameIdentifierFormat = nameIdentifierFormat
            self.additional = additional
        }
    }
}
