public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaPolicyActionInput: Hashable, Sendable, JSON.Coded {
        public var activeProviderId: Auth0.AttackProtectionCaptchaPolicyActionInput.ActiveProviderId?
        public var simpleCaptcha: JSON?
        public var authChallenge: Auth0.CaptchaPolicyActionAuthChallenge?
        public var recaptchaV2: Auth0.CaptchaPolicyActionRecaptchaV2Input?
        public var recaptchaEnterprise: Auth0.CaptchaPolicyActionRecaptchaEnterpriseInput?
        public var hcaptcha: Auth0.CaptchaPolicyActionHcaptchaInput?
        public var friendlyCaptcha: Auth0.CaptchaPolicyActionFriendlyCaptchaInput?
        public var arkose: Auth0.CaptchaPolicyActionArkoseInput?

        public init(
            activeProviderId: Auth0.AttackProtectionCaptchaPolicyActionInput.ActiveProviderId? = nil,
            simpleCaptcha: JSON? = nil,
            authChallenge: Auth0.CaptchaPolicyActionAuthChallenge? = nil,
            recaptchaV2: Auth0.CaptchaPolicyActionRecaptchaV2Input? = nil,
            recaptchaEnterprise: Auth0.CaptchaPolicyActionRecaptchaEnterpriseInput? = nil,
            hcaptcha: Auth0.CaptchaPolicyActionHcaptchaInput? = nil,
            friendlyCaptcha: Auth0.CaptchaPolicyActionFriendlyCaptchaInput? = nil,
            arkose: Auth0.CaptchaPolicyActionArkoseInput? = nil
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

extension Auth0.AttackProtectionCaptchaPolicyActionInput.ActiveProviderId {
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

extension Auth0.AttackProtectionCaptchaPolicyActionInput {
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
