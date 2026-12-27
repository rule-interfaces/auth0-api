public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Connections.Item {
    public struct Clients: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item {
    public var clients: Auth0.Path.Connections.Item.Clients { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.Clients {
    public func get(take: Int64? = nil, from: String? = nil) async throws(Auth0.Failure) -> Auth0.GetConnectionEnabledClientsResponseContent {
        try await self.contract.connections.clients.get(id: self.id, Auth0Contracts1.Connections.Clients.Request.GetQuery(take: take, from: from))
    }

    public func update(_ request: [Auth0Contracts1.Connections.Clients.Request.UpdateBody]) async throws(Auth0.Failure) { try await self.contract.connections.clients.update(id: self.id, request) }
}
