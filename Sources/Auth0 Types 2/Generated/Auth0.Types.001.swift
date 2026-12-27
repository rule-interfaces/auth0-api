public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionTrigger: Hashable, Sendable, JSON.Coded {
        public var id: Auth0.ActionTrigger.Id
        public var version: String?
        public var status: String?
        public var runtimes: [String]?
        public var defaultRuntime: String?
        public var compatibleTriggers: [Auth0.ActionTriggerCompatibleTrigger]?
        public var bindingPolicy: Auth0.ActionTrigger.BindingPolicy?

        public init(
            id: Auth0.ActionTrigger.Id,
            version: String? = nil,
            status: String? = nil,
            runtimes: [String]? = nil,
            defaultRuntime: String? = nil,
            compatibleTriggers: [Auth0.ActionTriggerCompatibleTrigger]? = nil,
            bindingPolicy: Auth0.ActionTrigger.BindingPolicy? = nil
        ) {
            self.id = id
            self.version = version
            self.status = status
            self.runtimes = runtimes
            self.defaultRuntime = defaultRuntime
            self.compatibleTriggers = compatibleTriggers
            self.bindingPolicy = bindingPolicy
        }
    }
}

extension Auth0.ActionTrigger.Id {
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

extension Auth0.ActionTrigger.BindingPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trigger-bound": .triggerBound
            case "entity-bound": .entityBound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .triggerBound: "trigger-bound"
        case .entityBound: "entity-bound"
        case .other(let value): value
        }
    }
}

extension Auth0.ActionTrigger {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Auth0.ActionTrigger {
    public enum BindingPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case triggerBound
        case entityBound
        case other(String)
    }
}
