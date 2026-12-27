public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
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

extension Auth0Contracts1.Branding.Phone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts1.Branding.Phone.Providers.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListBrandingPhoneProvidersResponseContent
            func create(_ request: Auth0Contracts1.Branding.Phone.Providers.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateBrandingPhoneProviderResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetBrandingPhoneProviderResponseContent
            func update(id: String, _ request: Auth0Contracts1.Branding.Phone.Providers.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateBrandingPhoneProviderResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func `try`(id: String, _ request: Auth0Contracts1.Branding.Phone.Providers.Request.Try) async throws(Auth0.Failure) -> Auth0.CreatePhoneProviderSendTestResponseContent
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers: HTTP.Interface {}

extension Auth0Contracts1.Branding.Phone.Providers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding/phone/providers"
        HTTP.Query.form(Auth0Contracts1.Branding.Phone.Providers.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/branding/phone/providers"
        HTTP.Body.json(Auth0Contracts1.Branding.Phone.Providers.Request.Create.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding/phone/providers"
        \.id
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/branding/phone/providers"
        \.id
        HTTP.Body.json(Auth0Contracts1.Branding.Phone.Providers.Request.Update.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/branding/phone/providers"
        \.id
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Try: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/branding/phone/providers"
        \.id
        "try"
        HTTP.Body.json(Auth0Contracts1.Branding.Phone.Providers.Request.Try.self)
    }
}

extension Auth0Contracts1.Branding.Phone.Providers {
    public enum Request {}
}

extension Auth0Contracts1.Branding.Phone.Providers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Auth0Contracts1.Branding.Phone.Providers.Request.Create.Name
        public var credentials: Auth0.PhoneProviderCredentials
        public var disabled: Bool?
        public var configuration: Auth0.PhoneProviderConfiguration?
        @Rest
        public var additional: [String: JSON]

        public init(
            name: Auth0Contracts1.Branding.Phone.Providers.Request.Create.Name,
            credentials: Auth0.PhoneProviderCredentials,
            disabled: Bool? = nil,
            configuration: Auth0.PhoneProviderConfiguration? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.name = name
            self.credentials = credentials
            self.disabled = disabled
            self.configuration = configuration
            self.additional = additional
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Auth0Contracts1.Branding.Phone.Providers.Request.Update.Name?
        public var disabled: Bool?
        public var credentials: Auth0.PhoneProviderCredentials?
        public var configuration: Auth0.PhoneProviderConfiguration?

        public init(
            name: Auth0Contracts1.Branding.Phone.Providers.Request.Update.Name? = nil,
            disabled: Bool? = nil,
            credentials: Auth0.PhoneProviderCredentials? = nil,
            configuration: Auth0.PhoneProviderConfiguration? = nil
        ) {
            self.name = name
            self.disabled = disabled
            self.credentials = credentials
            self.configuration = configuration
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Try: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var deliveryMethod: Auth0Contracts1.Branding.Phone.Providers.Request.Try.DeliveryMethod?

        public init(to: String, deliveryMethod: Auth0Contracts1.Branding.Phone.Providers.Request.Try.DeliveryMethod? = nil) {
            self.to = to
            self.deliveryMethod = deliveryMethod
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request.Create.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request.Create {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case custom
        case other(String)
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request.Update.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request.Update {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case custom
        case other(String)
    }
}

extension Auth0Contracts1.Branding.Phone.Providers.Request.Try.DeliveryMethod {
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

extension Auth0Contracts1.Branding.Phone.Providers.Request.Try {
    public enum DeliveryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case voice
        case other(String)
    }
}
