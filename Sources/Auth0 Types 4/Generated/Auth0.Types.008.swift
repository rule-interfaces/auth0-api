public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAttackProtectionCaptchaResponseContent: Hashable, Sendable, JSON.Coded {
        public var activeProviderId: String?
        public var arkose: Auth0.AttackProtectionCaptchaArkoseResponseContent?
        public var authChallenge: Auth0.AttackProtectionCaptchaAuthChallengeResponseContent?
        public var hcaptcha: Auth0.AttackProtectionCaptchaHcaptchaResponseContent?
        public var friendlyCaptcha: Auth0.AttackProtectionCaptchaFriendlyCaptchaResponseContent?
        public var recaptchaEnterprise: Auth0.AttackProtectionCaptchaRecaptchaEnterpriseResponseContent?
        public var recaptchaV2: Auth0.AttackProtectionCaptchaRecaptchaV2ResponseContent?
        public var simpleCaptcha: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            activeProviderId: String? = nil,
            arkose: Auth0.AttackProtectionCaptchaArkoseResponseContent? = nil,
            authChallenge: Auth0.AttackProtectionCaptchaAuthChallengeResponseContent? = nil,
            hcaptcha: Auth0.AttackProtectionCaptchaHcaptchaResponseContent? = nil,
            friendlyCaptcha: Auth0.AttackProtectionCaptchaFriendlyCaptchaResponseContent? = nil,
            recaptchaEnterprise: Auth0.AttackProtectionCaptchaRecaptchaEnterpriseResponseContent? = nil,
            recaptchaV2: Auth0.AttackProtectionCaptchaRecaptchaV2ResponseContent? = nil,
            simpleCaptcha: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.activeProviderId = activeProviderId
            self.arkose = arkose
            self.authChallenge = authChallenge
            self.hcaptcha = hcaptcha
            self.friendlyCaptcha = friendlyCaptcha
            self.recaptchaEnterprise = recaptchaEnterprise
            self.recaptchaV2 = recaptchaV2
            self.simpleCaptcha = simpleCaptcha
            self.additional = additional
        }
    }
}
