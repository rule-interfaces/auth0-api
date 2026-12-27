public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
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

extension Auth0Contracts1.Branding.Phone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var reset: Auth0Contracts1.Branding.Phone.Templates.Reset { get }
            func list(_ query: Auth0Contracts1.Branding.Phone.Templates.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListPhoneTemplatesResponseContent
            func create(_ request: Auth0Contracts1.Branding.Phone.Templates.Request.Create) async throws(Auth0.Failure) -> Auth0.CreatePhoneTemplateResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetPhoneTemplateResponseContent
            func update(id: String, _ request: Auth0Contracts1.Branding.Phone.Templates.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdatePhoneTemplateResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func `try`(
                id: String,
                _ headers: Auth0Contracts1.Branding.Phone.Templates.Request.TryHeaders,
                _ request: Auth0Contracts1.Branding.Phone.Templates.Request.Try
            ) async throws(Auth0.Failure) -> Auth0.CreatePhoneTemplateTestNotificationResponseContent
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates: HTTP.Interface {}

extension Auth0Contracts1.Branding.Phone.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding/phone/templates"
        HTTP.Query.form(Auth0Contracts1.Branding.Phone.Templates.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/branding/phone/templates"
        HTTP.Body.json(Auth0Contracts1.Branding.Phone.Templates.Request.Create.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding/phone/templates"
        \.id
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/branding/phone/templates"
        \.id
        HTTP.Body.json(Auth0Contracts1.Branding.Phone.Templates.Request.Update.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/branding/phone/templates"
        \.id
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Try: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/branding/phone/templates"
        \.id
        "try"
        HTTP.Header.record(Auth0Contracts1.Branding.Phone.Templates.Request.TryHeaders.self)
        HTTP.Body.json(Auth0Contracts1.Branding.Phone.Templates.Request.Try.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Templates {
    public enum Request {}
}

extension Auth0Contracts1.Branding.Phone.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: Auth0Contracts1.Branding.Phone.Templates.Request.Create.TypeValue?
        public var disabled: Bool?
        public var content: Auth0.PhoneTemplateContent?

        public init(type: Auth0Contracts1.Branding.Phone.Templates.Request.Create.TypeValue? = nil, disabled: Bool? = nil, content: Auth0.PhoneTemplateContent? = nil) {
            self.type = type
            self.disabled = disabled
            self.content = content
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var content: Auth0.PartialPhoneTemplateContent?
        public var disabled: Bool?

        public init(content: Auth0.PartialPhoneTemplateContent? = nil, disabled: Bool? = nil) {
            self.content = content
            self.disabled = disabled
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request {
    public struct TryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Try: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var deliveryMethod: Auth0Contracts1.Branding.Phone.Templates.Request.Try.DeliveryMethod?
        @Rest
        public var additional: [String: JSON]

        public init(to: String, deliveryMethod: Auth0Contracts1.Branding.Phone.Templates.Request.Try.DeliveryMethod? = nil, additional: [String: JSON] = [:]) {
            self.to = to
            self.deliveryMethod = deliveryMethod
            self.additional = additional
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "otp_verify": .otpVerify
            case "otp_enroll": .otpEnroll
            case "change_password": .changePassword
            case "blocked_account": .blockedAccount
            case "password_breach": .passwordBreach
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otpVerify: "otp_verify"
        case .otpEnroll: "otp_enroll"
        case .changePassword: "change_password"
        case .blockedAccount: "blocked_account"
        case .passwordBreach: "password_breach"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otpVerify
        case otpEnroll
        case changePassword
        case blockedAccount
        case passwordBreach
        case other(String)
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request.TryHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request.TryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request.Try.DeliveryMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Request.Try {
    public enum DeliveryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case voice
        case other(String)
    }
}
