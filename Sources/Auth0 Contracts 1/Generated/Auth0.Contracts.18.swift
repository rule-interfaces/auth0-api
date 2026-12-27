public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.AttackProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captcha: Captcha.Interface, Sendable {
        public protocol Interface {
            var policies: Auth0Contracts1.AttackProtection.Captcha.Policies { get }
            func get() async throws(Auth0.Failure) -> Auth0.GetAttackProtectionCaptchaResponseContent
            func update(_ request: Auth0Contracts1.AttackProtection.Captcha.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateAttackProtectionCaptchaResponseContent
        }
    }
}

extension Auth0Contracts1.AttackProtection.Captcha: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.Captcha.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/captcha"
    }
}

extension Auth0Contracts1.AttackProtection.Captcha.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/attack-protection/captcha"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.Captcha.Request.Update.self)
    }
}

extension Auth0Contracts1.AttackProtection.Captcha {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.Captcha.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var activeProviderId: Auth0Contracts1.AttackProtection.Captcha.Request.Update.ActiveProviderId?
        public var arkose: Auth0.AttackProtectionUpdateCaptchaArkose?
        public var authChallenge: Auth0.AttackProtectionCaptchaAuthChallengeRequest?
        public var hcaptcha: Auth0.AttackProtectionUpdateCaptchaHcaptcha?
        public var friendlyCaptcha: Auth0.AttackProtectionUpdateCaptchaFriendlyCaptcha?
        public var recaptchaEnterprise: Auth0.AttackProtectionUpdateCaptchaRecaptchaEnterprise?
        public var recaptchaV2: Auth0.AttackProtectionUpdateCaptchaRecaptchaV2?
        public var simpleCaptcha: JSON?

        public init(
            activeProviderId: Auth0Contracts1.AttackProtection.Captcha.Request.Update.ActiveProviderId? = nil,
            arkose: Auth0.AttackProtectionUpdateCaptchaArkose? = nil,
            authChallenge: Auth0.AttackProtectionCaptchaAuthChallengeRequest? = nil,
            hcaptcha: Auth0.AttackProtectionUpdateCaptchaHcaptcha? = nil,
            friendlyCaptcha: Auth0.AttackProtectionUpdateCaptchaFriendlyCaptcha? = nil,
            recaptchaEnterprise: Auth0.AttackProtectionUpdateCaptchaRecaptchaEnterprise? = nil,
            recaptchaV2: Auth0.AttackProtectionUpdateCaptchaRecaptchaV2? = nil,
            simpleCaptcha: JSON? = nil
        ) {
            self.activeProviderId = activeProviderId
            self.arkose = arkose
            self.authChallenge = authChallenge
            self.hcaptcha = hcaptcha
            self.friendlyCaptcha = friendlyCaptcha
            self.recaptchaEnterprise = recaptchaEnterprise
            self.recaptchaV2 = recaptchaV2
            self.simpleCaptcha = simpleCaptcha
        }
    }
}

extension Auth0Contracts1.AttackProtection.Captcha.Request.Update.ActiveProviderId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arkose": .arkose
            case "auth_challenge": .authChallenge
            case "friendly_captcha": .friendlyCaptcha
            case "hcaptcha": .hcaptcha
            case "recaptcha_v2": .recaptchaV2
            case "recaptcha_enterprise": .recaptchaEnterprise
            case "simple_captcha": .simpleCaptcha
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arkose: "arkose"
        case .authChallenge: "auth_challenge"
        case .friendlyCaptcha: "friendly_captcha"
        case .hcaptcha: "hcaptcha"
        case .recaptchaV2: "recaptcha_v2"
        case .recaptchaEnterprise: "recaptcha_enterprise"
        case .simpleCaptcha: "simple_captcha"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.AttackProtection.Captcha.Request.Update {
    public enum ActiveProviderId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arkose
        case authChallenge
        case friendlyCaptcha
        case hcaptcha
        case recaptchaV2
        case recaptchaEnterprise
        case simpleCaptcha
        case other(String)
    }
}
