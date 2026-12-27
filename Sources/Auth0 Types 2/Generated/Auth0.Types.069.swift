public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamFilter: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: Auth0.LogStreamFilter.Name?
        @Rest
        public var additional: [String: JSON]

        public init(type: String? = nil, name: Auth0.LogStreamFilter.Name? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.name = name
            self.additional = additional
        }
    }
}

extension Auth0.LogStreamFilter.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auth.login.fail": .authLoginFail
            case "auth.login.notification": .authLoginNotification
            case "auth.login.success": .authLoginSuccess
            case "auth.logout.fail": .authLogoutFail
            case "auth.logout.success": .authLogoutSuccess
            case "auth.signup.fail": .authSignupFail
            case "auth.signup.success": .authSignupSuccess
            case "auth.silent_auth.fail": .authSilentAuthFail
            case "auth.silent_auth.success": .authSilentAuthSuccess
            case "auth.token_exchange.fail": .authTokenExchangeFail
            case "auth.token_exchange.success": .authTokenExchangeSuccess
            case "management.fail": .managementFail
            case "management.success": .managementSuccess
            case "scim.event": .scimEvent
            case "system.notification": .systemNotification
            case "user.fail": .userFail
            case "user.notification": .userNotification
            case "user.success": .userSuccess
            case "actions": .actions
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authLoginFail: "auth.login.fail"
        case .authLoginNotification: "auth.login.notification"
        case .authLoginSuccess: "auth.login.success"
        case .authLogoutFail: "auth.logout.fail"
        case .authLogoutSuccess: "auth.logout.success"
        case .authSignupFail: "auth.signup.fail"
        case .authSignupSuccess: "auth.signup.success"
        case .authSilentAuthFail: "auth.silent_auth.fail"
        case .authSilentAuthSuccess: "auth.silent_auth.success"
        case .authTokenExchangeFail: "auth.token_exchange.fail"
        case .authTokenExchangeSuccess: "auth.token_exchange.success"
        case .managementFail: "management.fail"
        case .managementSuccess: "management.success"
        case .scimEvent: "scim.event"
        case .systemNotification: "system.notification"
        case .userFail: "user.fail"
        case .userNotification: "user.notification"
        case .userSuccess: "user.success"
        case .actions: "actions"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Auth0.LogStreamFilter {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authLoginFail
        case authLoginNotification
        case authLoginSuccess
        case authLogoutFail
        case authLogoutSuccess
        case authSignupFail
        case authSignupSuccess
        case authSilentAuthFail
        case authSilentAuthSuccess
        case authTokenExchangeFail
        case authTokenExchangeSuccess
        case managementFail
        case managementSuccess
        case scimEvent
        case systemNotification
        case userFail
        case userNotification
        case userSuccess
        case actions
        case other
        case otherValue(String)
    }
}
