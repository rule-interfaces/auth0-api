public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionExecutionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var triggerId: Auth0.GetActionExecutionResponseContent.TriggerId?
        public var status: Auth0.GetActionExecutionResponseContent.Status?
        public var results: [Auth0.ActionExecutionResult]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            triggerId: Auth0.GetActionExecutionResponseContent.TriggerId? = nil,
            status: Auth0.GetActionExecutionResponseContent.Status? = nil,
            results: [Auth0.ActionExecutionResult]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.triggerId = triggerId
            self.status = status
            self.results = results
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.GetActionExecutionResponseContent.TriggerId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "post-login": .postLogin
            case "credentials-exchange": .credentialsExchange
            case "pre-user-registration": .preUserRegistration
            case "post-user-registration": .postUserRegistration
            case "post-change-password": .postChangePassword
            case "send-phone-message": .sendPhoneMessage
            case "custom-phone-provider": .customPhoneProvider
            case "custom-email-provider": .customEmailProvider
            case "password-reset-post-challenge": .passwordResetPostChallenge
            case "custom-token-exchange": .customTokenExchange
            case "event-stream": .eventStream
            case "password-hash-migration": .passwordHashMigration
            case "login-post-identifier": .loginPostIdentifier
            case "signup-post-identifier": .signupPostIdentifier
            case "post-credential-validation": .postCredentialValidation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postLogin: "post-login"
        case .credentialsExchange: "credentials-exchange"
        case .preUserRegistration: "pre-user-registration"
        case .postUserRegistration: "post-user-registration"
        case .postChangePassword: "post-change-password"
        case .sendPhoneMessage: "send-phone-message"
        case .customPhoneProvider: "custom-phone-provider"
        case .customEmailProvider: "custom-email-provider"
        case .passwordResetPostChallenge: "password-reset-post-challenge"
        case .customTokenExchange: "custom-token-exchange"
        case .eventStream: "event-stream"
        case .passwordHashMigration: "password-hash-migration"
        case .loginPostIdentifier: "login-post-identifier"
        case .signupPostIdentifier: "signup-post-identifier"
        case .postCredentialValidation: "post-credential-validation"
        case .other(let value): value
        }
    }
}

extension Auth0.GetActionExecutionResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unspecified": .unspecified
            case "pending": .pending
            case "final": .final
            case "partial": .partial
            case "canceled": .canceled
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "unspecified"
        case .pending: "pending"
        case .final: "final"
        case .partial: "partial"
        case .canceled: "canceled"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Auth0.GetActionExecutionResponseContent {
    public enum TriggerId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postLogin
        case credentialsExchange
        case preUserRegistration
        case postUserRegistration
        case postChangePassword
        case sendPhoneMessage
        case customPhoneProvider
        case customEmailProvider
        case passwordResetPostChallenge
        case customTokenExchange
        case eventStream
        case passwordHashMigration
        case loginPostIdentifier
        case signupPostIdentifier
        case postCredentialValidation
        case other(String)
    }
}

extension Auth0.GetActionExecutionResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case pending
        case final
        case partial
        case canceled
        case suspended
        case other(String)
    }
}
