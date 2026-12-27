import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Users.Item {
    public struct EffectiveRoles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var effectiveRoles: Auth0.Path.Users.Item.EffectiveRoles { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.EffectiveRoles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListUserEffectiveRolesResponseContent {
        try await self.contract.users.effectiveRoles.list(id: self.id, Auth0Contracts4.Users.EffectiveRoles.Request.ListQuery(from: from, take: take))
    }
}
