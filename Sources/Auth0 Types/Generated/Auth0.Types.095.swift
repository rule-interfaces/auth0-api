public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionBinding: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var triggerId: Auth0.ActionBinding.TriggerId?
        public var displayName: String?
        public var action: Auth0.Action?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            id: String? = nil,
            triggerId: Auth0.ActionBinding.TriggerId? = nil,
            displayName: String? = nil,
            action: Auth0.Action? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.triggerId = triggerId
            self.displayName = displayName
            self.action = action
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.ActionBinding.TriggerId {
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

extension Auth0.ActionBinding {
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
