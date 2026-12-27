import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item {
    public struct ClientsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let clientId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func clients(_ clientId: String) -> Auth0.Path.Organizations.Item.ClientsStep { .init(contract: contract, id: id, clientId: clientId) }
}

extension Auth0.Path.Organizations.Item.ClientsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationClientResponseContent { try await self.contract.organizations.clients.get(id: self.id, clientId: self.clientId) }

    public func update(useForMemberAccess: Bool? = nil) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationClientResponseContent {
        try await self.contract.organizations.clients.update(id: self.id, clientId: self.clientId, Auth0Contracts3.Organizations.Clients.Request.Update(useForMemberAccess: useForMemberAccess))
    }
}
