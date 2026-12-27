public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKeyCredential: Hashable, Sendable, JSON.Coded {
        public let credentialType: Auth0.PublicKeyCredential.CredentialType
        public var pem: String
        public var name: String?
        public var alg: Auth0.PublicKeyCredential.Alg?
        public var parseExpiryFromCert: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kid: String?

        public init(
            pem: String,
            name: String? = nil,
            alg: Auth0.PublicKeyCredential.Alg? = nil,
            parseExpiryFromCert: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kid: String? = nil
        ) {
            self.pem = pem
            self.name = name
            self.alg = alg
            self.parseExpiryFromCert = parseExpiryFromCert
            self.expiresAt = expiresAt
            self.kid = kid
            self.credentialType = .publicKey
        }

        private init(
            credentialType: Auth0.PublicKeyCredential.CredentialType,
            pem: String,
            name: String?,
            alg: Auth0.PublicKeyCredential.Alg?,
            parseExpiryFromCert: Bool?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            kid: String?
        ) {
            self.credentialType = credentialType
            self.pem = pem
            self.name = name
            self.alg = alg
            self.parseExpiryFromCert = parseExpiryFromCert
            self.expiresAt = expiresAt
            self.kid = kid
        }
    }
}

extension Auth0.PublicKeyCredential.CredentialType {
    public var description: String { rawValue }
}

extension Auth0.PublicKeyCredential.Alg {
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

extension Auth0.PublicKeyCredential {
    public enum CredentialType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicKey = "public_key"
    }
}

extension Auth0.PublicKeyCredential {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case ps256
        case other(String)
    }
}
