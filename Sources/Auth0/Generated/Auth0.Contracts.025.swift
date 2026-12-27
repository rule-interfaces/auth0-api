public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_5

extension Auth0.Path.AttackProtection {
    public struct BreachedPasswordDetection: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection {
    public var breachedPasswordDetection: Auth0.Path.AttackProtection.BreachedPasswordDetection { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.BreachedPasswordDetection {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBreachedPasswordDetectionSettingsResponseContent { try await self.contract.attackProtection.breachedPasswordDetection.get() }

    public func update(
        enabled: Bool? = nil,
        shields: [Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Shields]? = nil,
        adminNotificationFrequency: [Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.AdminNotificationFrequency]? = nil,
        method: Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Method? = nil,
        stage: Auth0.BreachedPasswordDetectionStage? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent {
        try await self.contract.attackProtection.breachedPasswordDetection.update(
            Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update(
                enabled: enabled,
                shields: shields,
                adminNotificationFrequency: adminNotificationFrequency,
                method: method,
                stage: stage
            )
        )
    }
}
