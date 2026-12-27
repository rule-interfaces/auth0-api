import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5

extension Auth0.Path.Roles.Item {
    public struct Permissions: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Roles.Item {
    public var permissions: Auth0.Path.Roles.Item.Permissions { .init(contract: contract, id: id) }
}

extension Auth0.Path.Roles.Item.Permissions {
    public func list(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListRolePermissionsResponseContent {
        try await self.contract.roles.permissions.list(id: self.id, Auth0Contracts4.Roles.Permissions.Request.ListQuery(perPage: perPage, page: page, includeTotals: includeTotals))
    }

    public func create(permissions: [Auth0.PermissionRequestPayload]) async throws(Auth0.Failure) {
        try await self.contract.roles.permissions.create(id: self.id, Auth0Contracts4.Roles.Permissions.Request.Create(permissions: permissions))
    }

    public func delete(permissions: [Auth0.PermissionRequestPayload]) async throws(Auth0.Failure) {
        try await self.contract.roles.permissions.delete(id: self.id, Auth0Contracts4.Roles.Permissions.Request.Delete(permissions: permissions))
    }
}
