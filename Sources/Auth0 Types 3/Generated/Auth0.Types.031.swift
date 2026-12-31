public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAuthenticationMethodPrivateKeyJWT: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.CredentialId]

        public init(credentials: [Auth0.CredentialId]) {
            self.credentials = credentials
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAuthenticationMethodTLSClientAuth: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.CredentialId]

        public init(credentials: [Auth0.CredentialId]) {
            self.credentials = credentials
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAuthenticationMethodSelfSignedTLSClientAuth: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.CredentialId]

        public init(credentials: [Auth0.CredentialId]) {
            self.credentials = credentials
        }
    }
}
