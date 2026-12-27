public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4

extension Auth0.Path.AttackProtection {
    public struct BotDetection: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection {
    public var botDetection: Auth0.Path.AttackProtection.BotDetection { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.BotDetection {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBotDetectionSettingsResponseContent { try await self.contract.attackProtection.botDetection.get() }

    public func update(
        botDetectionLevel: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.BotDetectionLevel? = nil,
        challengePasswordPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordPolicy? = nil,
        challengePasswordlessPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordlessPolicy? = nil,
        challengePasswordResetPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordResetPolicy? = nil,
        allowlist: [Auth0.BotDetectionIPAddressOrCidrBlock]? = nil,
        monitoringModeEnabled: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateBotDetectionSettingsResponseContent {
        try await self.contract.attackProtection.botDetection.update(
            Auth0Contracts1.AttackProtection.BotDetection.Request.Update(
                botDetectionLevel: botDetectionLevel,
                challengePasswordPolicy: challengePasswordPolicy,
                challengePasswordlessPolicy: challengePasswordlessPolicy,
                challengePasswordResetPolicy: challengePasswordResetPolicy,
                allowlist: allowlist,
                monitoringModeEnabled: monitoringModeEnabled
            )
        )
    }
}
