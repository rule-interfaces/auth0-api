public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateSubjectDNCredential: Hashable, Sendable, JSON.Coded {
        public let credentialType: Auth0.CertificateSubjectDNCredential.CredentialType
        public var name: String?
        public var subjectDn: String?
        public var pem: String?

        public init(name: String? = nil, subjectDn: String? = nil, pem: String? = nil) {
            self.name = name
            self.subjectDn = subjectDn
            self.pem = pem
            self.credentialType = .certSubjectDn
        }

        private init(credentialType: Auth0.CertificateSubjectDNCredential.CredentialType, name: String?, subjectDn: String?, pem: String?) {
            self.credentialType = credentialType
            self.name = name
            self.subjectDn = subjectDn
            self.pem = pem
        }
    }
}

extension Auth0.CertificateSubjectDNCredential.CredentialType {
    public var description: String { rawValue }
}

extension Auth0.CertificateSubjectDNCredential {
    public enum CredentialType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case certSubjectDn = "cert_subject_dn"
    }
}
