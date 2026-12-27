import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Users.Item.EffectiveRoles.Sources {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.EffectiveRoles.Sources {
    public var groups: Auth0.Path.Users.Item.EffectiveRoles.Sources.Groups { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.EffectiveRoles.Sources.Groups {
    public func list(roleId: String, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListUserRoleSourceGroupsResponseContent {
        try await self.contract.users.effectiveRoles.sources.groups.list(id: self.id, Auth0Contracts4.Users.EffectiveRoles.Sources.Groups.Request.ListQuery(roleId: roleId, from: from, take: take))
    }
}
