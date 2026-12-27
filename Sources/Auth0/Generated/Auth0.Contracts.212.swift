import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Roles.Item {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Roles.Item {
    public var groups: Auth0.Path.Roles.Item.Groups { .init(contract: contract, id: id) }
}

extension Auth0.Path.Roles.Item.Groups {
    public func get(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListRoleGroupsResponseContent {
        try await self.contract.roles.groups.get(id: self.id, Auth0Contracts4.Roles.Groups.Request.GetQuery(from: from, take: take))
    }

    public func create(groups: [String]) async throws(Auth0.Failure) { try await self.contract.roles.groups.create(id: self.id, Auth0Contracts4.Roles.Groups.Request.Create(groups: groups)) }

    public func delete(groups: [String]) async throws(Auth0.Failure) { try await self.contract.roles.groups.delete(id: self.id, Auth0Contracts4.Roles.Groups.Request.Delete(groups: groups)) }
}
