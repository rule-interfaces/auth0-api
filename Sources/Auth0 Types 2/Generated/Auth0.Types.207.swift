public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X509CertificateCredential: Hashable, Sendable, JSON.Coded {
        public let credentialType: Auth0.X509CertificateCredential.CredentialType
        public var pem: String
        public var name: String?

        public init(pem: String, name: String? = nil) {
            self.pem = pem
            self.name = name
            self.credentialType = .x509Cert
        }

        private init(credentialType: Auth0.X509CertificateCredential.CredentialType, pem: String, name: String?) {
            self.credentialType = credentialType
            self.pem = pem
            self.name = name
        }
    }
}

extension Auth0.X509CertificateCredential.CredentialType {
    public var description: String { rawValue }
}

extension Auth0.X509CertificateCredential {
    public enum CredentialType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case x509Cert = "x509_cert"
    }
}
