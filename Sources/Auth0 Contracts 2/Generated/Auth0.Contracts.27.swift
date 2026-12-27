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

extension Auth0Contracts2.Guardian.Enrollments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ticket: Ticket.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.CreateHeaders,
                _ request: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create
            ) async throws(Auth0.Failure) -> Auth0.CreateGuardianEnrollmentTicketResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/guardian/enrollments/ticket"
        HTTP.Header.record(Auth0Contracts2.Guardian.Enrollments.Ticket.Request.CreateHeaders.self)
        HTTP.Body.json(Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create.self)
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var sendMail: Bool?
        public var emailLocale: String?
        public var factor: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create.Factor?
        public var allowMultipleEnrollments: Bool?

        public init(
            userId: String,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            sendMail: Bool? = nil,
            emailLocale: String? = nil,
            factor: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create.Factor? = nil,
            allowMultipleEnrollments: Bool? = nil
        ) {
            self.userId = userId
            self.email = email
            self.sendMail = sendMail
            self.emailLocale = emailLocale
            self.factor = factor
            self.allowMultipleEnrollments = allowMultipleEnrollments
        }
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Request.CreateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create.Factor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push-notification": .pushNotification
            case "phone": .phone
            case "email": .email
            case "otp": .otp
            case "webauthn-roaming": .webauthnRoaming
            case "webauthn-platform": .webauthnPlatform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pushNotification: "push-notification"
        case .phone: "phone"
        case .email: "email"
        case .otp: "otp"
        case .webauthnRoaming: "webauthn-roaming"
        case .webauthnPlatform: "webauthn-platform"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create {
    public enum Factor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pushNotification
        case phone
        case email
        case otp
        case webauthnRoaming
        case webauthnPlatform
        case other(String)
    }
}
