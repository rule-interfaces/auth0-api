public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5

extension Auth0.Path.Users {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users {
    public func callAsFunction(_ id: String) -> Auth0.Path.Users.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetUserResponseContent {
        try await self.contract.users.get(id: self.id, Auth0Contracts4.Users.Request.GetQuery(fields: fields, includeFields: includeFields))
    }

    public func update(_ headers: Auth0Contracts4.Users.Request.UpdateHeaders, _ request: Auth0Contracts4.Users.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateUserResponseContent {
        try await self.contract.users.update(id: self.id, headers, request)
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.users.delete(id: self.id) }

    public func recoveryCodeRegeneration() async throws(Auth0.Failure) -> Auth0.RegenerateUsersRecoveryCodeResponseContent { try await self.contract.users.recoveryCodeRegeneration(id: self.id) }

    public func revokeAccess(sessionId: String? = nil, preserveRefreshTokens: Bool? = nil) async throws(Auth0.Failure) {
        try await self.contract.users.revokeAccess(id: self.id, Auth0Contracts4.Users.Request.RevokeAccess(sessionId: sessionId, preserveRefreshTokens: preserveRefreshTokens))
    }
}
