public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CimdMappedClientAuthenticationMethodsPrivateKeyJwt: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.CimdMappedPrivateKeyJwtCredential]
        @Rest
        public var additional: [String: JSON]

        public init(credentials: [Auth0.CimdMappedPrivateKeyJwtCredential], additional: [String: JSON] = [:]) {
            self.credentials = credentials
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CspReportTo: Hashable, Sendable, JSON.Coded {
        public var group: String?
        public var maxAge: Int64?
        public var endpoints: [Auth0.CspReportToEndpoint]?

        public init(group: String? = nil, maxAge: Int64? = nil, endpoints: [Auth0.CspReportToEndpoint]? = nil) {
            self.group = group
            self.maxAge = maxAge
            self.endpoints = endpoints
        }
    }
}
