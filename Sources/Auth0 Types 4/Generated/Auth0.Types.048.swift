public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardianFactor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var trialExpired: Bool?
        public var name: Auth0.GuardianFactor.Name?
        public var settings: Auth0.GuardianFactorSettings?

        public init(enabled: Bool, trialExpired: Bool? = nil, name: Auth0.GuardianFactor.Name? = nil, settings: Auth0.GuardianFactorSettings? = nil) {
            self.enabled = enabled
            self.trialExpired = trialExpired
            self.name = name
            self.settings = settings
        }
    }
}

extension Auth0.GuardianFactor.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push-notification": .pushNotification
            case "sms": .sms
            case "email": .email
            case "duo": .duo
            case "otp": .otp
            case "webauthn-roaming": .webauthnRoaming
            case "webauthn-platform": .webauthnPlatform
            case "recovery-code": .recoveryCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pushNotification: "push-notification"
        case .sms: "sms"
        case .email: "email"
        case .duo: "duo"
        case .otp: "otp"
        case .webauthnRoaming: "webauthn-roaming"
        case .webauthnPlatform: "webauthn-platform"
        case .recoveryCode: "recovery-code"
        case .other(let value): value
        }
    }
}

extension Auth0.GuardianFactor {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pushNotification
        case sms
        case email
        case duo
        case otp
        case webauthnRoaming
        case webauthnPlatform
        case recoveryCode
        case other(String)
    }
}
