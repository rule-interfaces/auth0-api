public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path.Connections.Item {
    public struct Keys: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item {
    public var keys: Auth0.Path.Connections.Item.Keys { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.Keys {
    public func list() async throws(Auth0.Failure) -> [Auth0.ConnectionKey] { try await self.contract.connections.keys.list(id: self.id) }

    public func create(signingAlg: Auth0Contracts1.Connections.Keys.Request.Create.SigningAlg? = nil) async throws(Auth0.Failure) -> [Auth0Contracts1.Connections.Keys.Reply.Create] {
        try await self.contract.connections.keys.create(id: self.id, Auth0Contracts1.Connections.Keys.Request.Create(signingAlg: signingAlg))
    }
}
