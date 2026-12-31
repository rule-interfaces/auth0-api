public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchClientCredentialResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var kid: String?
        public var alg: Auth0.PatchClientCredentialResponseContent.Alg?
        public var credentialType: Auth0.PatchClientCredentialResponseContent.CredentialType?
        public var subjectDn: String?
        public var thumbprintSha256: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            name: String? = nil,
            kid: String? = nil,
            alg: Auth0.PatchClientCredentialResponseContent.Alg? = nil,
            credentialType: Auth0.PatchClientCredentialResponseContent.CredentialType? = nil,
            subjectDn: String? = nil,
            thumbprintSha256: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.kid = kid
            self.alg = alg
            self.credentialType = credentialType
            self.subjectDn = subjectDn
            self.thumbprintSha256 = thumbprintSha256
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.additional = additional
        }
    }
}

extension Auth0.PatchClientCredentialResponseContent.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "RS384": .rs384
            case "PS256": .ps256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .ps256: "PS256"
        case .other(let value): value
        }
    }
}

extension Auth0.PatchClientCredentialResponseContent.CredentialType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public_key": .publicKey
            case "cert_subject_dn": .certSubjectDn
            case "x509_cert": .x509Cert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publicKey: "public_key"
        case .certSubjectDn: "cert_subject_dn"
        case .x509Cert: "x509_cert"
        case .other(let value): value
        }
    }
}

extension Auth0.PatchClientCredentialResponseContent {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case ps256
        case other(String)
    }
}

extension Auth0.PatchClientCredentialResponseContent {
    public enum CredentialType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicKey
        case certSubjectDn
        case x509Cert
        case other(String)
    }
}
