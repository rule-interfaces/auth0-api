public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_6

extension Auth0.Path {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var roles: Auth0.Path.Roles { .init(contract: contract) }
}

extension Auth0.Path.Roles {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        includeTotals: Bool? = nil,
        nameFilter: String? = nil,
        type: Auth0Contracts4.Roles.Request.ListQuery.TypeValue? = nil,
        ownerId: String? = nil,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListRolesResponseContent {
        try await self.contract.roles.list(
            Auth0Contracts4.Roles.Request.ListQuery(perPage: perPage, page: page, includeTotals: includeTotals, nameFilter: nameFilter, type: type, ownerId: ownerId, from: from, take: take)
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        type: Auth0Contracts4.Roles.Request.Create.TypeValue? = nil,
        ownerId: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateRoleResponseContent {
        try await self.contract.roles.create(Auth0Contracts4.Roles.Request.Create(name: name, description: description, type: type, ownerId: ownerId))
    }
}
