public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSignedRequestObjectWithCredentialId: Hashable, Sendable, JSON.Coded {
        public var required: Bool?
        public var credentials: [Auth0.CredentialId]?

        public init(required: Bool? = nil, credentials: [Auth0.CredentialId]? = nil) {
            self.required = required
            self.credentials = credentials
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTokenVaultPrivilegedAccessWithCredentialId: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.CredentialId]
        public var ipAllowlist: [Auth0.TokenVaultPrivilegedAccessIpAllowlistEntry]?
        public var grants: [Auth0.TokenVaultPrivilegedAccessGrant]?

        public init(credentials: [Auth0.CredentialId], ipAllowlist: [Auth0.TokenVaultPrivilegedAccessIpAllowlistEntry]? = nil, grants: [Auth0.TokenVaultPrivilegedAccessGrant]? = nil) {
            self.credentials = credentials
            self.ipAllowlist = ipAllowlist
            self.grants = grants
        }
    }
}
