public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0Contracts1.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(clientId: String) async throws(Auth0.Failure) -> [Auth0.ClientCredential]
            func create(clientId: String, _ request: Auth0Contracts1.Clients.Credentials.Request.Create) async throws(Auth0.Failure) -> Auth0.PostClientCredentialResponseContent
            func get(clientId: String, credentialId: String) async throws(Auth0.Failure) -> Auth0.GetClientCredentialResponseContent
            func update(clientId: String, credentialId: String, _ request: Auth0Contracts1.Clients.Credentials.Request.Update) async throws(Auth0.Failure) -> Auth0.PatchClientCredentialResponseContent
            func delete(clientId: String, credentialId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Clients.Credentials: HTTP.Interface {}

extension Auth0Contracts1.Clients.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/clients"
        \.clientId
        "credentials"
    }
}

extension Auth0Contracts1.Clients.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/clients"
        \.clientId
        "credentials"
        HTTP.Body.json(Auth0Contracts1.Clients.Credentials.Request.Create.self)
    }
}

extension Auth0Contracts1.Clients.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/clients"
        \.clientId
        "credentials"
        \.credentialId
    }
}

extension Auth0Contracts1.Clients.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/clients"
        \.clientId
        "credentials"
        \.credentialId
        HTTP.Body.json(Auth0Contracts1.Clients.Credentials.Request.Update.self)
    }
}

extension Auth0Contracts1.Clients.Credentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/clients"
        \.clientId
        "credentials"
        \.credentialId
    }
}

extension Auth0Contracts1.Clients.Credentials {
    public enum Request {}
}

extension Auth0Contracts1.Clients.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var credentialType: Auth0Contracts1.Clients.Credentials.Request.Create.CredentialType
        public var name: String?
        public var subjectDn: String?
        public var pem: String?
        public var alg: Auth0Contracts1.Clients.Credentials.Request.Create.Alg?
        public var parseExpiryFromCert: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kid: String?

        public init(
            credentialType: Auth0Contracts1.Clients.Credentials.Request.Create.CredentialType,
            name: String? = nil,
            subjectDn: String? = nil,
            pem: String? = nil,
            alg: Auth0Contracts1.Clients.Credentials.Request.Create.Alg? = nil,
            parseExpiryFromCert: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kid: String? = nil
        ) {
            self.credentialType = credentialType
            self.name = name
            self.subjectDn = subjectDn
            self.pem = pem
            self.alg = alg
            self.parseExpiryFromCert = parseExpiryFromCert
            self.expiresAt = expiresAt
            self.kid = kid
        }
    }
}

extension Auth0Contracts1.Clients.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension Auth0Contracts1.Clients.Credentials.Request.Create.CredentialType {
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

extension Auth0Contracts1.Clients.Credentials.Request.Create.Alg {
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

extension Auth0Contracts1.Clients.Credentials.Request.Create {
    public enum CredentialType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicKey
        case certSubjectDn
        case x509Cert
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Credentials.Request.Create {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case ps256
        case other(String)
    }
}
