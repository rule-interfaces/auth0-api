public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path.AttackProtection {
    public struct SuspiciousIpThrottling: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection {
    public var suspiciousIpThrottling: Auth0.Path.AttackProtection.SuspiciousIpThrottling { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.SuspiciousIpThrottling {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSuspiciousIPThrottlingSettingsResponseContent { try await self.contract.attackProtection.suspiciousIpThrottling.get() }

    public func update(
        enabled: Bool? = nil,
        shields: [Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update.Shields]? = nil,
        allowlist: [Auth0.SuspiciousIPThrottlingAllowlistItem]? = nil,
        stage: Auth0.SuspiciousIPThrottlingStage? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateSuspiciousIPThrottlingSettingsResponseContent {
        try await self.contract.attackProtection.suspiciousIpThrottling.update(
            Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update(enabled: enabled, shields: shields, allowlist: allowlist, stage: stage)
        )
    }
}
