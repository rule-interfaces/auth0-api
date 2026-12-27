import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.RiskAssessments {
    public struct Settings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.RiskAssessments {
    public var settings: Auth0.Path.RiskAssessments.Settings { .init(contract: contract) }
}

extension Auth0.Path.RiskAssessments.Settings {
    public func get() async throws(Auth0.Failure) -> Auth0.GetRiskAssessmentsSettingsResponseContent { try await self.contract.riskAssessments.settings.get() }

    public func update(enabled: Bool) async throws(Auth0.Failure) -> Auth0.UpdateRiskAssessmentsSettingsResponseContent {
        try await self.contract.riskAssessments.settings.update(Auth0Contracts4.RiskAssessments.Settings.Request.Update(enabled: enabled))
    }
}
