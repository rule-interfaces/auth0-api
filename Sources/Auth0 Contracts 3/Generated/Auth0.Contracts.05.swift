public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerificationEmail: VerificationEmail.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Auth0Contracts3.Jobs.VerificationEmail.Request.CreateHeaders,
                _ request: Auth0Contracts3.Jobs.VerificationEmail.Request.Create
            ) async throws(Auth0.Failure) -> Auth0.CreateVerificationEmailResponseContent
        }
    }
}

extension Auth0Contracts3.Jobs.VerificationEmail: HTTP.Interface {}

extension Auth0Contracts3.Jobs.VerificationEmail.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/jobs/verification-email"
        HTTP.Header.record(Auth0Contracts3.Jobs.VerificationEmail.Request.CreateHeaders.self)
        HTTP.Body.json(Auth0Contracts3.Jobs.VerificationEmail.Request.Create.self)
    }
}

extension Auth0Contracts3.Jobs.VerificationEmail {
    public enum Request {}
}

extension Auth0Contracts3.Jobs.VerificationEmail.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts3.Jobs.VerificationEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var clientId: String?
        public var identity: Auth0.Identity?
        public var organizationId: String?

        public init(userId: String, clientId: String? = nil, identity: Auth0.Identity? = nil, organizationId: String? = nil) {
            self.userId = userId
            self.clientId = clientId
            self.identity = identity
            self.organizationId = organizationId
        }
    }
}

extension Auth0Contracts3.Jobs.VerificationEmail.Request.CreateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts3.Jobs.VerificationEmail.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}
