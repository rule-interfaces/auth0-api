import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Roles.Item {
    public struct Users: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Roles.Item {
    public var users: Auth0.Path.Roles.Item.Users { .init(contract: contract, id: id) }
}

extension Auth0.Path.Roles.Item.Users {
    public func list(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListRoleUsersResponseContent {
        try await self.contract.roles.users.list(id: self.id, Auth0Contracts4.Roles.Users.Request.ListQuery(perPage: perPage, page: page, includeTotals: includeTotals, from: from, take: take))
    }

    public func create(users: [String]) async throws(Auth0.Failure) { try await self.contract.roles.users.create(id: self.id, Auth0Contracts4.Roles.Users.Request.Create(users: users)) }
}
