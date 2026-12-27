import Auth0_Contracts_1
public import Auth0_Types

extension Auth0.Path.Connections.Item {
    public struct Status: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item {
    public var status: Auth0.Path.Connections.Item.Status { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.Status {
    public func get() async throws(Auth0.Failure) { try await self.contract.connections.status.get(id: self.id) }
}
