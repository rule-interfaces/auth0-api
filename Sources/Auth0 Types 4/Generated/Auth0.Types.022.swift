public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FedCMLoginPatch: Hashable, Sendable, JSON.Coded {
        public var google: Auth0.FedCMLoginGooglePatch?

        public init(google: Auth0.FedCMLoginGooglePatch? = nil) {
            self.google = google
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var privateKeyJwt: Auth0.ClientAuthenticationMethodPrivateKeyJWT?
        public var tlsClientAuth: Auth0.ClientAuthenticationMethodTLSClientAuth?
        public var selfSignedTlsClientAuth: Auth0.ClientAuthenticationMethodSelfSignedTLSClientAuth?

        public init(
            privateKeyJwt: Auth0.ClientAuthenticationMethodPrivateKeyJWT? = nil,
            tlsClientAuth: Auth0.ClientAuthenticationMethodTLSClientAuth? = nil,
            selfSignedTlsClientAuth: Auth0.ClientAuthenticationMethodSelfSignedTLSClientAuth? = nil
        ) {
            self.privateKeyJwt = privateKeyJwt
            self.tlsClientAuth = tlsClientAuth
            self.selfSignedTlsClientAuth = selfSignedTlsClientAuth
        }
    }
}
