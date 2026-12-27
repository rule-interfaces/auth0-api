public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path.SelfServiceProfiles {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.SelfServiceProfiles {
    public func callAsFunction(_ id: String) -> Auth0.Path.SelfServiceProfiles.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.SelfServiceProfiles.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSelfServiceProfileResponseContent { try await self.contract.selfServiceProfiles.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        branding: Auth0.SelfServiceProfileBrandingProperties? = nil,
        allowedStrategies: [Auth0Contracts4.SelfServiceProfiles.Request.Update.AllowedStrategies]? = nil,
        userAttributes: [Auth0.SelfServiceProfileUserAttribute]? = nil,
        userAttributeProfileId: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateSelfServiceProfileResponseContent {
        try await self.contract.selfServiceProfiles.update(
            id: self.id,
            Auth0Contracts4.SelfServiceProfiles.Request.Update(
                name: name,
                description: description,
                branding: branding,
                allowedStrategies: allowedStrategies,
                userAttributes: userAttributes,
                userAttributeProfileId: userAttributeProfileId
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.selfServiceProfiles.delete(id: self.id) }

    public func ssoTicket(
        _ headers: Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketIdHeaders,
        _ request: Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketId
    ) async throws(Auth0.Failure) -> Auth0.CreateSelfServiceProfileSsoTicketResponseContent {
        try await self.contract.selfServiceProfiles.ssoTicketId(id: self.id, headers, request)
    }
}
