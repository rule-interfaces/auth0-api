import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Roles {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Roles {
    public func callAsFunction(_ id: String) -> Auth0.Path.Roles.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Roles.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetRoleResponseContent { try await self.contract.roles.get(id: self.id) }

    public func update(name: String? = nil, description: String? = nil) async throws(Auth0.Failure) -> Auth0.UpdateRoleResponseContent {
        try await self.contract.roles.update(id: self.id, Auth0Contracts4.Roles.Request.Update(name: name, description: description))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.roles.delete(id: self.id) }
}
