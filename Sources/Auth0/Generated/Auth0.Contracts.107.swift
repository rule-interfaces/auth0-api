import Auth0_Contracts_2
public import Auth0_Types

extension Auth0.Path.Grants {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Grants {
    public func callAsFunction(_ id: String) -> Auth0.Path.Grants.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Grants.Item {
    public func delete() async throws(Auth0.Failure) { try await self.contract.grants.delete(id: self.id) }
}
