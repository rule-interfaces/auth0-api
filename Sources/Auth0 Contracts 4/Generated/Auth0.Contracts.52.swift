public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4.VerifiableCredentials.Verification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.ListQuery
            ) async throws(Auth0.Failure) -> Auth0.ListVerifiableCredentialTemplatesPaginatedResponseContent
            func create(_ request: Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateVerifiableCredentialTemplateResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetVerifiableCredentialTemplateResponseContent
            func update(
                id: String,
                _ request: Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateVerifiableCredentialTemplateResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates: HTTP.Interface {}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/verifiable-credentials/verification/templates"
        HTTP.Query.form(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/verifiable-credentials/verification/templates"
        HTTP.Body.json(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.Create.self)
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/verifiable-credentials/verification/templates"
        \.id
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/verifiable-credentials/verification/templates"
        \.id
        HTTP.Body.json(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.Update.self)
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/verifiable-credentials/verification/templates"
        \.id
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates {
    public enum Request {}
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var dialect: String
        public var presentation: Auth0.MdlPresentationRequest
        public var wellKnownTrustedIssuers: String
        public var customCertificateAuthority: String?

        public init(name: String, type: String, dialect: String, presentation: Auth0.MdlPresentationRequest, wellKnownTrustedIssuers: String, customCertificateAuthority: String? = nil) {
            self.name = name
            self.type = type
            self.dialect = dialect
            self.presentation = presentation
            self.wellKnownTrustedIssuers = wellKnownTrustedIssuers
            self.customCertificateAuthority = customCertificateAuthority
        }
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var dialect: String?
        public var presentation: Auth0.MdlPresentationRequest?
        public var wellKnownTrustedIssuers: String?
        public var version: Double?

        public init(
            name: String? = nil,
            type: String? = nil,
            dialect: String? = nil,
            presentation: Auth0.MdlPresentationRequest? = nil,
            wellKnownTrustedIssuers: String? = nil,
            version: Double? = nil
        ) {
            self.name = name
            self.type = type
            self.dialect = dialect
            self.presentation = presentation
            self.wellKnownTrustedIssuers = wellKnownTrustedIssuers
            self.version = version
        }
    }
}
