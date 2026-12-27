import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Groups {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Groups {
    public func callAsFunction(_ id: String) -> Auth0.Path.Groups.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Groups.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGroupResponseContent { try await self.contract.groups.get(id: self.id) }

    public func delete() async throws(Auth0.Failure) { try await self.contract.groups.delete(id: self.id) }
}
