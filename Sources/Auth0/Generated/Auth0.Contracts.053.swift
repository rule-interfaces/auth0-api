public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Clients.Item {
    public struct Connections: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Clients.Item {
    public var connections: Auth0.Path.Clients.Item.Connections { .init(contract: contract, id: id) }
}

extension Auth0.Path.Clients.Item.Connections {
    public func get(
        strategy: [Auth0Contracts1.Clients.Connections.Request.GetQuery.Strategy]? = nil,
        from: String? = nil,
        take: Int64? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListClientConnectionsResponseContent {
        try await self.contract.clients.connections.get(
            id: self.id,
            Auth0Contracts1.Clients.Connections.Request.GetQuery(strategy: strategy, from: from, take: take, fields: fields, includeFields: includeFields)
        )
    }
}
