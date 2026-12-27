public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_4
public import JSON

extension Auth0.Path.Emails {
    public struct Provider: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Emails {
    public var provider: Auth0.Path.Emails.Provider { .init(contract: contract) }
}

extension Auth0.Path.Emails.Provider {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetEmailProviderResponseContent {
        try await self.contract.emails.provider.get(Auth0Contracts2.Emails.Provider.Request.GetQuery(fields: fields, includeFields: includeFields))
    }

    public func create(
        name: Auth0Contracts2.Emails.Provider.Request.Create.Name,
        credentials: Auth0.EmailProviderCredentialsSchema,
        enabled: Bool? = nil,
        defaultFromAddress: String? = nil,
        settings: JSON? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateEmailProviderResponseContent {
        try await self.contract.emails.provider.create(
            Auth0Contracts2.Emails.Provider.Request.Create(name: name, credentials: credentials, enabled: enabled, defaultFromAddress: defaultFromAddress, settings: settings)
        )
    }

    public func update(
        name: Auth0Contracts2.Emails.Provider.Request.Update.Name? = nil,
        enabled: Bool? = nil,
        defaultFromAddress: String? = nil,
        credentials: Auth0.EmailProviderCredentialsSchema? = nil,
        settings: JSON? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateEmailProviderResponseContent {
        try await self.contract.emails.provider.update(
            Auth0Contracts2.Emails.Provider.Request.Update(name: name, enabled: enabled, defaultFromAddress: defaultFromAddress, credentials: credentials, settings: settings)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.emails.provider.delete() }
}
