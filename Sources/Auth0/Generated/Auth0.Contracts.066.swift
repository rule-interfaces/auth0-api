public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Connections.Item.Keys {
    public struct Rotate: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item.Keys {
    public var rotate: Auth0.Path.Connections.Item.Keys.Rotate { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.Keys.Rotate {
    public func callAsFunction(
        signingAlg: Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction.SigningAlg? = nil
    ) async throws(Auth0.Failure) -> Auth0.RotateConnectionsKeysResponseContent {
        try await self.contract.connections.keys.rotate(id: self.id, Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction(signingAlg: signingAlg))
    }
}
