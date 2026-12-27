public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSignedRequestObjectWithPublicKey: Hashable, Sendable, JSON.Coded {
        public var required: Bool?
        public var credentials: [Auth0.PublicKeyCredential]?

        public init(required: Bool? = nil, credentials: [Auth0.PublicKeyCredential]? = nil) {
            self.required = required
            self.credentials = credentials
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTokenVaultPrivilegedAccessWithPublicKey: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.PublicKeyCredential]
        public var ipAllowlist: [Auth0.TokenVaultPrivilegedAccessIpAllowlistEntry]?
        public var grants: [Auth0.TokenVaultPrivilegedAccessGrant]?

        public init(credentials: [Auth0.PublicKeyCredential], ipAllowlist: [Auth0.TokenVaultPrivilegedAccessIpAllowlistEntry]? = nil, grants: [Auth0.TokenVaultPrivilegedAccessGrant]? = nil) {
            self.credentials = credentials
            self.ipAllowlist = ipAllowlist
            self.grants = grants
        }
    }
}
