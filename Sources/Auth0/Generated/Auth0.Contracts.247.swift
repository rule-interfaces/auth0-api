import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Users.Item {
    public struct EffectivePermissions: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var effectivePermissions: Auth0.Path.Users.Item.EffectivePermissions { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.EffectivePermissions {
    public func list(resourceServerIdentifier: String, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListUserEffectivePermissionsResponseContent {
        try await self.contract.users.effectivePermissions.list(
            id: self.id,
            Auth0Contracts4.Users.EffectivePermissions.Request.ListQuery(resourceServerIdentifier: resourceServerIdentifier, from: from, take: take)
        )
    }
}
