public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailTemplates: EmailTemplates.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Auth0Contracts2.EmailTemplates.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateEmailTemplateResponseContent
            func get(templateName: String) async throws(Auth0.Failure) -> Auth0.GetEmailTemplateResponseContent
            func replace(templateName: String, _ request: Auth0Contracts2.EmailTemplates.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetEmailTemplateResponseContent
            func update(templateName: String, _ request: Auth0Contracts2.EmailTemplates.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateEmailTemplateResponseContent
        }
    }
}

extension Auth0Contracts2.EmailTemplates: HTTP.Interface {}

extension Auth0Contracts2.EmailTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/email-templates"
        HTTP.Body.json(Auth0Contracts2.EmailTemplates.Request.Create.self)
    }
}

extension Auth0Contracts2.EmailTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/email-templates"
        \.templateName
    }
}

extension Auth0Contracts2.EmailTemplates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/email-templates"
        \.templateName
        HTTP.Body.json(Auth0Contracts2.EmailTemplates.Request.Replace.self)
    }
}

extension Auth0Contracts2.EmailTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/email-templates"
        \.templateName
        HTTP.Body.json(Auth0Contracts2.EmailTemplates.Request.Update.self)
    }
}

extension Auth0Contracts2.EmailTemplates {
    public enum Request {}
}

extension Auth0Contracts2.EmailTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var template: Auth0Contracts2.EmailTemplates.Request.Create.Template
        public var body: String?
        public var from: String?
        @Named("resultUrl")
        public var resultUrl: String?
        public var subject: String?
        public var syntax: String?
        @Named("urlLifetimeInSeconds")
        public var urlLifetimeInSeconds: Double?
        @Named("includeEmailInRedirect")
        public var includeEmailInRedirect: Bool?
        public var enabled: Bool?

        public init(
            template: Auth0Contracts2.EmailTemplates.Request.Create.Template,
            body: String? = nil,
            from: String? = nil,
            resultUrl: String? = nil,
            subject: String? = nil,
            syntax: String? = nil,
            urlLifetimeInSeconds: Double? = nil,
            includeEmailInRedirect: Bool? = nil,
            enabled: Bool? = nil
        ) {
            self.template = template
            self.body = body
            self.from = from
            self.resultUrl = resultUrl
            self.subject = subject
            self.syntax = syntax
            self.urlLifetimeInSeconds = urlLifetimeInSeconds
            self.includeEmailInRedirect = includeEmailInRedirect
            self.enabled = enabled
        }
    }
}

extension Auth0Contracts2.EmailTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var template: Auth0Contracts2.EmailTemplates.Request.Replace.Template
        public var body: String?
        public var from: String?
        @Named("resultUrl")
        public var resultUrl: String?
        public var subject: String?
        public var syntax: String?
        @Named("urlLifetimeInSeconds")
        public var urlLifetimeInSeconds: Double?
        @Named("includeEmailInRedirect")
        public var includeEmailInRedirect: Bool?
        public var enabled: Bool?

        public init(
            template: Auth0Contracts2.EmailTemplates.Request.Replace.Template,
            body: String? = nil,
            from: String? = nil,
            resultUrl: String? = nil,
            subject: String? = nil,
            syntax: String? = nil,
            urlLifetimeInSeconds: Double? = nil,
            includeEmailInRedirect: Bool? = nil,
            enabled: Bool? = nil
        ) {
            self.template = template
            self.body = body
            self.from = from
            self.resultUrl = resultUrl
            self.subject = subject
            self.syntax = syntax
            self.urlLifetimeInSeconds = urlLifetimeInSeconds
            self.includeEmailInRedirect = includeEmailInRedirect
            self.enabled = enabled
        }
    }
}

extension Auth0Contracts2.EmailTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var template: Auth0Contracts2.EmailTemplates.Request.Update.Template?
        public var body: String?
        public var from: String?
        @Named("resultUrl")
        public var resultUrl: String?
        public var subject: String?
        public var syntax: String?
        @Named("urlLifetimeInSeconds")
        public var urlLifetimeInSeconds: Double?
        @Named("includeEmailInRedirect")
        public var includeEmailInRedirect: Bool?
        public var enabled: Bool?

        public init(
            template: Auth0Contracts2.EmailTemplates.Request.Update.Template? = nil,
            body: String? = nil,
            from: String? = nil,
            resultUrl: String? = nil,
            subject: String? = nil,
            syntax: String? = nil,
            urlLifetimeInSeconds: Double? = nil,
            includeEmailInRedirect: Bool? = nil,
            enabled: Bool? = nil
        ) {
            self.template = template
            self.body = body
            self.from = from
            self.resultUrl = resultUrl
            self.subject = subject
            self.syntax = syntax
            self.urlLifetimeInSeconds = urlLifetimeInSeconds
            self.includeEmailInRedirect = includeEmailInRedirect
            self.enabled = enabled
        }
    }
}

extension Auth0Contracts2.EmailTemplates.Request.Create.Template {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verify_email": .verifyEmail
            case "verify_email_by_code": .verifyEmailByCode
            case "auth_email_by_code": .authEmailByCode
            case "reset_email": .resetEmail
            case "reset_email_by_code": .resetEmailByCode
            case "welcome_email": .welcomeEmail
            case "blocked_account": .blockedAccount
            case "stolen_credentials": .stolenCredentials
            case "enrollment_email": .enrollmentEmail
            case "mfa_oob_code": .mfaOobCode
            case "user_invitation": .userInvitation
            case "change_password": .changePassword
            case "password_reset": .passwordReset
            case "async_approval": .asyncApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verifyEmail: "verify_email"
        case .verifyEmailByCode: "verify_email_by_code"
        case .authEmailByCode: "auth_email_by_code"
        case .resetEmail: "reset_email"
        case .resetEmailByCode: "reset_email_by_code"
        case .welcomeEmail: "welcome_email"
        case .blockedAccount: "blocked_account"
        case .stolenCredentials: "stolen_credentials"
        case .enrollmentEmail: "enrollment_email"
        case .mfaOobCode: "mfa_oob_code"
        case .userInvitation: "user_invitation"
        case .changePassword: "change_password"
        case .passwordReset: "password_reset"
        case .asyncApproval: "async_approval"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.EmailTemplates.Request.Create {
    public enum Template: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verifyEmail
        case verifyEmailByCode
        case authEmailByCode
        case resetEmail
        case resetEmailByCode
        case welcomeEmail
        case blockedAccount
        case stolenCredentials
        case enrollmentEmail
        case mfaOobCode
        case userInvitation
        case changePassword
        case passwordReset
        case asyncApproval
        case other(String)
    }
}

extension Auth0Contracts2.EmailTemplates.Request.Replace.Template {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verify_email": .verifyEmail
            case "verify_email_by_code": .verifyEmailByCode
            case "auth_email_by_code": .authEmailByCode
            case "reset_email": .resetEmail
            case "reset_email_by_code": .resetEmailByCode
            case "welcome_email": .welcomeEmail
            case "blocked_account": .blockedAccount
            case "stolen_credentials": .stolenCredentials
            case "enrollment_email": .enrollmentEmail
            case "mfa_oob_code": .mfaOobCode
            case "user_invitation": .userInvitation
            case "change_password": .changePassword
            case "password_reset": .passwordReset
            case "async_approval": .asyncApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verifyEmail: "verify_email"
        case .verifyEmailByCode: "verify_email_by_code"
        case .authEmailByCode: "auth_email_by_code"
        case .resetEmail: "reset_email"
        case .resetEmailByCode: "reset_email_by_code"
        case .welcomeEmail: "welcome_email"
        case .blockedAccount: "blocked_account"
        case .stolenCredentials: "stolen_credentials"
        case .enrollmentEmail: "enrollment_email"
        case .mfaOobCode: "mfa_oob_code"
        case .userInvitation: "user_invitation"
        case .changePassword: "change_password"
        case .passwordReset: "password_reset"
        case .asyncApproval: "async_approval"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.EmailTemplates.Request.Replace {
    public enum Template: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verifyEmail
        case verifyEmailByCode
        case authEmailByCode
        case resetEmail
        case resetEmailByCode
        case welcomeEmail
        case blockedAccount
        case stolenCredentials
        case enrollmentEmail
        case mfaOobCode
        case userInvitation
        case changePassword
        case passwordReset
        case asyncApproval
        case other(String)
    }
}

extension Auth0Contracts2.EmailTemplates.Request.Update.Template {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verify_email": .verifyEmail
            case "verify_email_by_code": .verifyEmailByCode
            case "auth_email_by_code": .authEmailByCode
            case "reset_email": .resetEmail
            case "reset_email_by_code": .resetEmailByCode
            case "welcome_email": .welcomeEmail
            case "blocked_account": .blockedAccount
            case "stolen_credentials": .stolenCredentials
            case "enrollment_email": .enrollmentEmail
            case "mfa_oob_code": .mfaOobCode
            case "user_invitation": .userInvitation
            case "change_password": .changePassword
            case "password_reset": .passwordReset
            case "async_approval": .asyncApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verifyEmail: "verify_email"
        case .verifyEmailByCode: "verify_email_by_code"
        case .authEmailByCode: "auth_email_by_code"
        case .resetEmail: "reset_email"
        case .resetEmailByCode: "reset_email_by_code"
        case .welcomeEmail: "welcome_email"
        case .blockedAccount: "blocked_account"
        case .stolenCredentials: "stolen_credentials"
        case .enrollmentEmail: "enrollment_email"
        case .mfaOobCode: "mfa_oob_code"
        case .userInvitation: "user_invitation"
        case .changePassword: "change_password"
        case .passwordReset: "password_reset"
        case .asyncApproval: "async_approval"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.EmailTemplates.Request.Update {
    public enum Template: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verifyEmail
        case verifyEmailByCode
        case authEmailByCode
        case resetEmail
        case resetEmailByCode
        case welcomeEmail
        case blockedAccount
        case stolenCredentials
        case enrollmentEmail
        case mfaOobCode
        case userInvitation
        case changePassword
        case passwordReset
        case asyncApproval
        case other(String)
    }
}
