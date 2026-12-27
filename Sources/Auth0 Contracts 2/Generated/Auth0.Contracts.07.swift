public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_4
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

extension Auth0Contracts2.Emails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Provider: Provider.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Auth0Contracts2.Emails.Provider.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetEmailProviderResponseContent
            func create(_ request: Auth0Contracts2.Emails.Provider.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateEmailProviderResponseContent
            func update(_ request: Auth0Contracts2.Emails.Provider.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateEmailProviderResponseContent
            func delete() async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Emails.Provider: HTTP.Interface {}

extension Auth0Contracts2.Emails.Provider.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/emails/provider"
        HTTP.Query.form(Auth0Contracts2.Emails.Provider.Request.GetQuery.self)
    }
}

extension Auth0Contracts2.Emails.Provider.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/emails/provider"
        HTTP.Body.json(Auth0Contracts2.Emails.Provider.Request.Create.self)
    }
}

extension Auth0Contracts2.Emails.Provider.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/emails/provider"
        HTTP.Body.json(Auth0Contracts2.Emails.Provider.Request.Update.self)
    }
}

extension Auth0Contracts2.Emails.Provider.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/emails/provider"
    }
}

extension Auth0Contracts2.Emails.Provider {
    public enum Request {}
}

extension Auth0Contracts2.Emails.Provider.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?

        public init(fields: String? = nil, includeFields: Bool? = nil) {
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts2.Emails.Provider.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Auth0Contracts2.Emails.Provider.Request.Create.Name
        public var credentials: Auth0.EmailProviderCredentialsSchema
        public var enabled: Bool?
        public var defaultFromAddress: String?
        public var settings: JSON?

        public init(
            name: Auth0Contracts2.Emails.Provider.Request.Create.Name,
            credentials: Auth0.EmailProviderCredentialsSchema,
            enabled: Bool? = nil,
            defaultFromAddress: String? = nil,
            settings: JSON? = nil
        ) {
            self.name = name
            self.credentials = credentials
            self.enabled = enabled
            self.defaultFromAddress = defaultFromAddress
            self.settings = settings
        }
    }
}

extension Auth0Contracts2.Emails.Provider.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Auth0Contracts2.Emails.Provider.Request.Update.Name?
        public var enabled: Bool?
        public var defaultFromAddress: String?
        public var credentials: Auth0.EmailProviderCredentialsSchema?
        public var settings: JSON?

        public init(
            name: Auth0Contracts2.Emails.Provider.Request.Update.Name? = nil,
            enabled: Bool? = nil,
            defaultFromAddress: String? = nil,
            credentials: Auth0.EmailProviderCredentialsSchema? = nil,
            settings: JSON? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.defaultFromAddress = defaultFromAddress
            self.credentials = credentials
            self.settings = settings
        }
    }
}

extension Auth0Contracts2.Emails.Provider.Request.Create.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mailgun": .mailgun
            case "mandrill": .mandrill
            case "sendgrid": .sendgrid
            case "resend": .resend
            case "ses": .ses
            case "sparkpost": .sparkpost
            case "smtp": .smtp
            case "azure_cs": .azureCs
            case "ms365": .ms365
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mailgun: "mailgun"
        case .mandrill: "mandrill"
        case .sendgrid: "sendgrid"
        case .resend: "resend"
        case .ses: "ses"
        case .sparkpost: "sparkpost"
        case .smtp: "smtp"
        case .azureCs: "azure_cs"
        case .ms365: "ms365"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Emails.Provider.Request.Create {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mailgun
        case mandrill
        case sendgrid
        case resend
        case ses
        case sparkpost
        case smtp
        case azureCs
        case ms365
        case custom
        case other(String)
    }
}

extension Auth0Contracts2.Emails.Provider.Request.Update.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mailgun": .mailgun
            case "mandrill": .mandrill
            case "sendgrid": .sendgrid
            case "resend": .resend
            case "ses": .ses
            case "sparkpost": .sparkpost
            case "smtp": .smtp
            case "azure_cs": .azureCs
            case "ms365": .ms365
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mailgun: "mailgun"
        case .mandrill: "mandrill"
        case .sendgrid: "sendgrid"
        case .resend: "resend"
        case .ses: "ses"
        case .sparkpost: "sparkpost"
        case .smtp: "smtp"
        case .azureCs: "azure_cs"
        case .ms365: "ms365"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Emails.Provider.Request.Update {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mailgun
        case mandrill
        case sendgrid
        case resend
        case ses
        case sparkpost
        case smtp
        case azureCs
        case ms365
        case custom
        case other(String)
    }
}
