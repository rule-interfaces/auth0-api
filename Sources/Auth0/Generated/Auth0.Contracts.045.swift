public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.ClientGrants {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.ClientGrants {
    public func callAsFunction(_ id: String) -> Auth0.Path.ClientGrants.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.ClientGrants.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetClientGrantResponseContent { try await self.contract.clientGrants.get(id: self.id) }

    public func update(
        scope: [String]? = nil,
        organizationUsage: Auth0Contracts1.ClientGrants.Request.Update.OrganizationUsage? = nil,
        allowAnyOrganization: Bool? = nil,
        authorizationDetailsTypes: [String]? = nil,
        allowAllScopes: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateClientGrantResponseContent {
        try await self.contract.clientGrants.update(
            id: self.id,
            Auth0Contracts1.ClientGrants.Request.Update(
                scope: scope,
                organizationUsage: organizationUsage,
                allowAnyOrganization: allowAnyOrganization,
                authorizationDetailsTypes: authorizationDetailsTypes,
                allowAllScopes: allowAllScopes
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.clientGrants.delete(id: self.id) }
}
