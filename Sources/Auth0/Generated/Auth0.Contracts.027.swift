public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0.Path.AttackProtection {
    public struct Captcha: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection {
    public var captcha: Auth0.Path.AttackProtection.Captcha { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.Captcha {
    public func get() async throws(Auth0.Failure) -> Auth0.GetAttackProtectionCaptchaResponseContent { try await self.contract.attackProtection.captcha.get() }

    public func update(
        activeProviderId: Auth0Contracts1.AttackProtection.Captcha.Request.Update.ActiveProviderId? = nil,
        arkose: Auth0.AttackProtectionUpdateCaptchaArkose? = nil,
        authChallenge: Auth0.AttackProtectionCaptchaAuthChallengeRequest? = nil,
        hcaptcha: Auth0.AttackProtectionUpdateCaptchaHcaptcha? = nil,
        friendlyCaptcha: Auth0.AttackProtectionUpdateCaptchaFriendlyCaptcha? = nil,
        recaptchaEnterprise: Auth0.AttackProtectionUpdateCaptchaRecaptchaEnterprise? = nil,
        recaptchaV2: Auth0.AttackProtectionUpdateCaptchaRecaptchaV2? = nil,
        simpleCaptcha: JSON? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateAttackProtectionCaptchaResponseContent {
        try await self.contract.attackProtection.captcha.update(
            Auth0Contracts1.AttackProtection.Captcha.Request.Update(
                activeProviderId: activeProviderId,
                arkose: arkose,
                authChallenge: authChallenge,
                hcaptcha: hcaptcha,
                friendlyCaptcha: friendlyCaptcha,
                recaptchaEnterprise: recaptchaEnterprise,
                recaptchaV2: recaptchaV2,
                simpleCaptcha: simpleCaptcha
            )
        )
    }
}
