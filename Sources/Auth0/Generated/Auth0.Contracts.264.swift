import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Users.Item {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var roles: Auth0.Path.Users.Item.Roles { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Roles {
    public func list(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListUserRolesResponseContent {
        try await self.contract.users.roles.list(id: self.id, Auth0Contracts4.Users.Roles.Request.ListQuery(perPage: perPage, page: page, includeTotals: includeTotals))
    }

    public func create(roles: [String]) async throws(Auth0.Failure) { try await self.contract.users.roles.create(id: self.id, Auth0Contracts4.Users.Roles.Request.Create(roles: roles)) }

    public func delete(roles: [String]) async throws(Auth0.Failure) { try await self.contract.users.roles.delete(id: self.id, Auth0Contracts4.Users.Roles.Request.Delete(roles: roles)) }
}
