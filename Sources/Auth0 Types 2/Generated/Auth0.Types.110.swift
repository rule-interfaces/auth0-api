public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaPolicyAction: Hashable, Sendable, JSON.Coded {
        public var activeProviderId: Auth0.AttackProtectionCaptchaPolicyAction.ActiveProviderId?
        public var simpleCaptcha: JSON?
        public var authChallenge: Auth0.CaptchaPolicyActionAuthChallenge?
        public var recaptchaV2: Auth0.CaptchaPolicyActionRecaptchaV2?
        public var recaptchaEnterprise: Auth0.CaptchaPolicyActionRecaptchaEnterprise?
        public var hcaptcha: Auth0.CaptchaPolicyActionHcaptcha?
        public var friendlyCaptcha: Auth0.CaptchaPolicyActionFriendlyCaptcha?
        public var arkose: Auth0.CaptchaPolicyActionArkose?

        public init(
            activeProviderId: Auth0.AttackProtectionCaptchaPolicyAction.ActiveProviderId? = nil,
            simpleCaptcha: JSON? = nil,
            authChallenge: Auth0.CaptchaPolicyActionAuthChallenge? = nil,
            recaptchaV2: Auth0.CaptchaPolicyActionRecaptchaV2? = nil,
            recaptchaEnterprise: Auth0.CaptchaPolicyActionRecaptchaEnterprise? = nil,
            hcaptcha: Auth0.CaptchaPolicyActionHcaptcha? = nil,
            friendlyCaptcha: Auth0.CaptchaPolicyActionFriendlyCaptcha? = nil,
            arkose: Auth0.CaptchaPolicyActionArkose? = nil
        ) {
            self.activeProviderId = activeProviderId
            self.simpleCaptcha = simpleCaptcha
            self.authChallenge = authChallenge
            self.recaptchaV2 = recaptchaV2
            self.recaptchaEnterprise = recaptchaEnterprise
            self.hcaptcha = hcaptcha
            self.friendlyCaptcha = friendlyCaptcha
            self.arkose = arkose
        }
    }
}

extension Auth0.AttackProtectionCaptchaPolicyAction.ActiveProviderId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple_captcha": .simpleCaptcha
            case "auth_challenge": .authChallenge
            case "recaptcha_v2": .recaptchaV2
            case "recaptcha_enterprise": .recaptchaEnterprise
            case "hcaptcha": .hcaptcha
            case "friendly_captcha": .friendlyCaptcha
            case "arkose": .arkose
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simpleCaptcha: "simple_captcha"
        case .authChallenge: "auth_challenge"
        case .recaptchaV2: "recaptcha_v2"
        case .recaptchaEnterprise: "recaptcha_enterprise"
        case .hcaptcha: "hcaptcha"
        case .friendlyCaptcha: "friendly_captcha"
        case .arkose: "arkose"
        case .other(let value): value
        }
    }
}

extension Auth0.AttackProtectionCaptchaPolicyAction {
    public enum ActiveProviderId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simpleCaptcha
        case authChallenge
        case recaptchaV2
        case recaptchaEnterprise
        case hcaptcha
        case friendlyCaptcha
        case arkose
        case other(String)
    }
}
