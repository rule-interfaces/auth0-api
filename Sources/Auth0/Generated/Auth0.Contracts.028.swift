import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4

extension Auth0.Path.AttackProtection.Captcha {
    public struct Policies: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection.Captcha {
    public var policies: Auth0.Path.AttackProtection.Captcha.Policies { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.Captcha.Policies {
    public func list() async throws(Auth0.Failure) -> [Auth0.AttackProtectionCaptchaPolicy] { try await self.contract.attackProtection.captcha.policies.list() }

    public func create(
        name: String,
        priority: Int64,
        match: Auth0.AttackProtectionCaptchaPolicyMatch,
        action: Auth0.AttackProtectionCaptchaPolicyActionInput,
        description: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.AttackProtectionCaptchaPolicy {
        try await self.contract.attackProtection.captcha.policies.create(
            Auth0Contracts1.AttackProtection.Captcha.Policies.Request.Create(name: name, priority: priority, match: match, action: action, description: description)
        )
    }
}
