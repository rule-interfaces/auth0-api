import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Users.Item.EffectivePermissions.Sources {
    public struct EffectiveRoles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.EffectivePermissions.Sources {
    public var effectiveRoles: Auth0.Path.Users.Item.EffectivePermissions.Sources.EffectiveRoles { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.EffectivePermissions.Sources.EffectiveRoles {
    public func list(
        resourceServerIdentifier: String,
        permissionName: String,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListUserEffectivePermissionRoleSourcesResponseContent {
        try await self.contract.users.effectivePermissions.sources.effectiveRoles.list(
            id: self.id,
            Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.Request.ListQuery(
                resourceServerIdentifier: resourceServerIdentifier,
                permissionName: permissionName,
                from: from,
                take: take
            )
        )
    }
}
