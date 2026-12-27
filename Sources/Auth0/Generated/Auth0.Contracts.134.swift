public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.PushNotification {
    public struct SelectedProvider: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.PushNotification {
    public var selectedProvider: Auth0.Path.Guardian.Factors.PushNotification.SelectedProvider { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.PushNotification.SelectedProvider {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderPushNotificationResponseContent {
        try await self.contract.guardian.factors.pushNotification.selectedProvider.get()
    }

    public func replace(
        provider: Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider.Request.Replace.Provider
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPushNotificationResponseContent {
        try await self.contract.guardian.factors.pushNotification.selectedProvider.replace(Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider.Request.Replace(provider: provider))
    }
}
