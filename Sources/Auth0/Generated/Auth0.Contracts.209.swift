import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.RiskAssessments.Settings {
    public struct NewDevice: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.RiskAssessments.Settings {
    public var newDevice: Auth0.Path.RiskAssessments.Settings.NewDevice { .init(contract: contract) }
}

extension Auth0.Path.RiskAssessments.Settings.NewDevice {
    public func get() async throws(Auth0.Failure) -> Auth0.GetRiskAssessmentsSettingsNewDeviceResponseContent { try await self.contract.riskAssessments.settings.newDevice.get() }

    public func update(rememberFor: Int64) async throws(Auth0.Failure) -> Auth0.UpdateRiskAssessmentsSettingsNewDeviceResponseContent {
        try await self.contract.riskAssessments.settings.newDevice.update(Auth0Contracts4.RiskAssessments.Settings.NewDevice.Request.Update(rememberFor: rememberFor))
    }
}
