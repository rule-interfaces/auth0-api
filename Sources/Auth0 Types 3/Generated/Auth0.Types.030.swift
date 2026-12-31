public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientCreateAuthenticationMethodTLSClientAuth: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.CertificateSubjectDNCredential]

        public init(credentials: [Auth0.CertificateSubjectDNCredential]) {
            self.credentials = credentials
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClientAuthenticationMethodSelfSignedTLSClientAuth: Hashable, Sendable, JSON.Coded {
        public var credentials: [Auth0.X509CertificateCredential]

        public init(credentials: [Auth0.X509CertificateCredential]) {
            self.credentials = credentials
        }
    }
}
