public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_4
public import Auth0_Types_6
public import JSON

extension Auth0.Path.Branding.Phone {
    public struct Providers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding.Phone {
    public var providers: Auth0.Path.Branding.Phone.Providers { .init(contract: contract) }
}

extension Auth0.Path.Branding.Phone.Providers {
    public func list(disabled: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListBrandingPhoneProvidersResponseContent {
        try await self.contract.branding.phone.providers.list(Auth0Contracts1.Branding.Phone.Providers.Request.ListQuery(disabled: disabled))
    }

    public func create(
        name: Auth0Contracts1.Branding.Phone.Providers.Request.Create.Name,
        credentials: Auth0.PhoneProviderCredentials,
        disabled: Bool? = nil,
        configuration: Auth0.PhoneProviderConfiguration? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Auth0.Failure) -> Auth0.CreateBrandingPhoneProviderResponseContent {
        try await self.contract.branding.phone.providers.create(
            Auth0Contracts1.Branding.Phone.Providers.Request.Create(name: name, credentials: credentials, disabled: disabled, configuration: configuration, additional: additional)
        )
    }
}
