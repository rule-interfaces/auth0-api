public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Phone {
    public struct SelectedProvider: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Phone {
    public var selectedProvider: Auth0.Path.Guardian.Factors.Phone.SelectedProvider { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Phone.SelectedProvider {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderPhoneResponseContent { try await self.contract.guardian.factors.phone.selectedProvider.get() }

    public func replace(
        provider: Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace.Provider
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPhoneResponseContent {
        try await self.contract.guardian.factors.phone.selectedProvider.replace(Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace(provider: provider))
    }
}
