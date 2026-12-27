public import Auth0_Types
public import Auth0_Types_1
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct PasswordChange: PasswordChange.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Auth0Contracts4.Tickets.PasswordChange.Request.CreateHeaders,
                _ request: Auth0Contracts4.Tickets.PasswordChange.Request.Create
            ) async throws(Auth0.Failure) -> Auth0.ChangePasswordTicketResponseContent
        }
    }
}

extension Auth0Contracts4.Tickets.PasswordChange: HTTP.Interface {}

extension Auth0Contracts4.Tickets.PasswordChange.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tickets/password-change"
        HTTP.Header.record(Auth0Contracts4.Tickets.PasswordChange.Request.CreateHeaders.self)
        HTTP.Body.json(Auth0Contracts4.Tickets.PasswordChange.Request.Create.self)
    }
}

extension Auth0Contracts4.Tickets.PasswordChange {
    public enum Request {}
}

extension Auth0Contracts4.Tickets.PasswordChange.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts4.Tickets.PasswordChange.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var resultUrl: String?
        public var userId: String?
        public var clientId: String?
        public var organizationId: String?
        public var connectionId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var ttlSec: Int64?
        public var markEmailAsVerified: Bool?
        @Named("includeEmailInRedirect")
        public var includeEmailInRedirect: Bool?
        public var identity: Auth0.ChangePasswordTicketIdentity?

        public init(
            resultUrl: String? = nil,
            userId: String? = nil,
            clientId: String? = nil,
            organizationId: String? = nil,
            connectionId: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            ttlSec: Int64? = nil,
            markEmailAsVerified: Bool? = nil,
            includeEmailInRedirect: Bool? = nil,
            identity: Auth0.ChangePasswordTicketIdentity? = nil
        ) {
            self.resultUrl = resultUrl
            self.userId = userId
            self.clientId = clientId
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.email = email
            self.ttlSec = ttlSec
            self.markEmailAsVerified = markEmailAsVerified
            self.includeEmailInRedirect = includeEmailInRedirect
            self.identity = identity
        }
    }
}

extension Auth0Contracts4.Tickets.PasswordChange.Request.CreateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts4.Tickets.PasswordChange.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}
