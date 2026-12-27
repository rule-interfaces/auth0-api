public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientCreateAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var privateKeyJwt: Auth0.ClientCreateAuthenticationMethodPrivateKeyJWT?
        public var tlsClientAuth: Auth0.ClientCreateAuthenticationMethodTLSClientAuth?
        public var selfSignedTlsClientAuth: Auth0.CreateClientAuthenticationMethodSelfSignedTLSClientAuth?

        public init(
            privateKeyJwt: Auth0.ClientCreateAuthenticationMethodPrivateKeyJWT? = nil,
            tlsClientAuth: Auth0.ClientCreateAuthenticationMethodTLSClientAuth? = nil,
            selfSignedTlsClientAuth: Auth0.CreateClientAuthenticationMethodSelfSignedTLSClientAuth? = nil
        ) {
            self.privateKeyJwt = privateKeyJwt
            self.tlsClientAuth = tlsClientAuth
            self.selfSignedTlsClientAuth = selfSignedTlsClientAuth
        }
    }
}
