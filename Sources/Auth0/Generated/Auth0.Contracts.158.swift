import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Keys.NetworkAcls {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Keys.NetworkAcls {
    public func callAsFunction(_ id: String) -> Auth0.Path.Keys.NetworkAcls.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Keys.NetworkAcls.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.NetworkAclKey { try await self.contract.keys.networkAcls.get(id: self.id) }

    public func delete() async throws(Auth0.Failure) { try await self.contract.keys.networkAcls.delete(id: self.id) }
}
