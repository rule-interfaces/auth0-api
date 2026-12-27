public import Auth0_Types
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

extension Auth0Contracts4.Tickets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailVerification: EmailVerification.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Auth0Contracts4.Tickets.EmailVerification.Request.CreateHeaders,
                _ request: Auth0Contracts4.Tickets.EmailVerification.Request.Create
            ) async throws(Auth0.Failure) -> Auth0.VerifyEmailTicketResponseContent
        }
    }
}

extension Auth0Contracts4.Tickets.EmailVerification: HTTP.Interface {}

extension Auth0Contracts4.Tickets.EmailVerification.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tickets/email-verification"
        HTTP.Header.record(Auth0Contracts4.Tickets.EmailVerification.Request.CreateHeaders.self)
        HTTP.Body.json(Auth0Contracts4.Tickets.EmailVerification.Request.Create.self)
    }
}

extension Auth0Contracts4.Tickets.EmailVerification {
    public enum Request {}
}

extension Auth0Contracts4.Tickets.EmailVerification.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts4.Tickets.EmailVerification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var resultUrl: String?
        public var clientId: String?
        public var organizationId: String?
        public var ttlSec: Int64?
        @Named("includeEmailInRedirect")
        public var includeEmailInRedirect: Bool?
        public var identity: Auth0.Identity?

        public init(
            userId: String,
            resultUrl: String? = nil,
            clientId: String? = nil,
            organizationId: String? = nil,
            ttlSec: Int64? = nil,
            includeEmailInRedirect: Bool? = nil,
            identity: Auth0.Identity? = nil
        ) {
            self.userId = userId
            self.resultUrl = resultUrl
            self.clientId = clientId
            self.organizationId = organizationId
            self.ttlSec = ttlSec
            self.includeEmailInRedirect = includeEmailInRedirect
            self.identity = identity
        }
    }
}

extension Auth0Contracts4.Tickets.EmailVerification.Request.CreateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts4.Tickets.EmailVerification.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}
