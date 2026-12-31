public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSharePoint: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var externalUrl: Auth0.ClientAddonSharePointExternalURL?
        @Rest
        public var additional: [String: JSON]

        public init(url: String? = nil, externalUrl: Auth0.ClientAddonSharePointExternalURL? = nil, additional: [String: JSON] = [:]) {
            self.url = url
            self.externalUrl = externalUrl
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientCreateAuthenticationMethodPrivateKeyJWT: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.PublicKeyCredential]

        public init(credentials: [Auth0.PublicKeyCredential]) {
            self.credentials = credentials
        }
    }
}
