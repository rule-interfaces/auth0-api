import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path.Organizations.Item {
    public struct Clients: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var clients: Auth0.Path.Organizations.Item.Clients { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.Clients {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationClientsResponseContent {
        try await self.contract.organizations.clients.list(id: self.id, Auth0Contracts3.Organizations.Clients.Request.ListQuery(from: from, take: take))
    }

    public func create(clients: [Auth0.CreateOrganizationClientRequestItem]) async throws(Auth0.Failure) -> [Auth0.OrganizationClient] {
        try await self.contract.organizations.clients.create(id: self.id, Auth0Contracts3.Organizations.Clients.Request.Create(clients: clients))
    }

    public func delete(clients: [String]) async throws(Auth0.Failure) {
        try await self.contract.organizations.clients.delete(id: self.id, Auth0Contracts3.Organizations.Clients.Request.Delete(clients: clients))
    }
}
