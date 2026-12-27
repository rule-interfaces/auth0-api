import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Groups.Item {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Groups.Item {
    public var roles: Auth0.Path.Groups.Item.Roles { .init(contract: contract, id: id) }
}

extension Auth0.Path.Groups.Item.Roles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListGroupRolesResponseContent {
        try await self.contract.groups.roles.list(id: self.id, Auth0Contracts2.Groups.Roles.Request.ListQuery(from: from, take: take))
    }

    public func create(roles: [String]) async throws(Auth0.Failure) { try await self.contract.groups.roles.create(id: self.id, Auth0Contracts2.Groups.Roles.Request.Create(roles: roles)) }

    public func delete(roles: [String]) async throws(Auth0.Failure) { try await self.contract.groups.roles.delete(id: self.id, Auth0Contracts2.Groups.Roles.Request.Delete(roles: roles)) }
}
