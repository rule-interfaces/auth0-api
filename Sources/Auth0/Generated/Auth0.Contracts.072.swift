import Auth0_Contracts_1
public import Auth0_Types

extension Auth0.Path.Connections.Item {
    public struct Users: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item {
    public var users: Auth0.Path.Connections.Item.Users { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.Users {
    public func delete(email: String) async throws(Auth0.Failure) {
        try await self.contract.connections.users.delete(id: self.id, Auth0Contracts1.Connections.Users.Request.DeleteQuery(email: email))
    }
}
