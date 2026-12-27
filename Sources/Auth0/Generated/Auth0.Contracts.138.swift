public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Sms {
    public struct SelectedProvider: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Sms {
    public var selectedProvider: Auth0.Path.Guardian.Factors.Sms.SelectedProvider { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Sms.SelectedProvider {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderSmsResponseContent { try await self.contract.guardian.factors.sms.selectedProvider.get() }

    public func replace(provider: Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider.Request.Replace.Provider) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderSmsResponseContent {
        try await self.contract.guardian.factors.sms.selectedProvider.replace(Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider.Request.Replace(provider: provider))
    }
}
