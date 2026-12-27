public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path.Branding.Phone.Providers {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Branding.Phone.Providers {
    public func callAsFunction(_ id: String) -> Auth0.Path.Branding.Phone.Providers.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Branding.Phone.Providers.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBrandingPhoneProviderResponseContent { try await self.contract.branding.phone.providers.get(id: self.id) }

    public func update(
        name: Auth0Contracts1.Branding.Phone.Providers.Request.Update.Name? = nil,
        disabled: Bool? = nil,
        credentials: Auth0.PhoneProviderCredentials? = nil,
        configuration: Auth0.PhoneProviderConfiguration? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateBrandingPhoneProviderResponseContent {
        try await self.contract.branding.phone.providers.update(
            id: self.id,
            Auth0Contracts1.Branding.Phone.Providers.Request.Update(name: name, disabled: disabled, credentials: credentials, configuration: configuration)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.branding.phone.providers.delete(id: self.id) }

    public func `try`(
        to: String,
        deliveryMethod: Auth0Contracts1.Branding.Phone.Providers.Request.Try.DeliveryMethod? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreatePhoneProviderSendTestResponseContent {
        try await self.contract.branding.phone.providers.`try`(id: self.id, Auth0Contracts1.Branding.Phone.Providers.Request.Try(to: to, deliveryMethod: deliveryMethod))
    }
}
