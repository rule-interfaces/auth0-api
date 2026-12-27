import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5

extension Auth0.Path.Users.Item {
    public struct Permissions: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var permissions: Auth0.Path.Users.Item.Permissions { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Permissions {
    public func list(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListUserPermissionsResponseContent {
        try await self.contract.users.permissions.list(id: self.id, Auth0Contracts4.Users.Permissions.Request.ListQuery(perPage: perPage, page: page, includeTotals: includeTotals))
    }

    public func create(permissions: [Auth0.PermissionRequestPayload]) async throws(Auth0.Failure) {
        try await self.contract.users.permissions.create(id: self.id, Auth0Contracts4.Users.Permissions.Request.Create(permissions: permissions))
    }

    public func delete(permissions: [Auth0.PermissionRequestPayload]) async throws(Auth0.Failure) {
        try await self.contract.users.permissions.delete(id: self.id, Auth0Contracts4.Users.Permissions.Request.Delete(permissions: permissions))
    }
}
