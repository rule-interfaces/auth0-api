public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmailTemplateResponseContent: Hashable, Sendable, JSON.Coded {
        public var template: Auth0.UpdateEmailTemplateResponseContent.Template?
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
            template: Auth0.UpdateEmailTemplateResponseContent.Template? = nil,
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

extension Auth0.UpdateEmailTemplateResponseContent.Template {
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

extension Auth0.UpdateEmailTemplateResponseContent {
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
