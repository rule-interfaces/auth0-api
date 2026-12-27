import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.User {
    public struct RefreshTokens: Sendable {
        package let contract: Auth0Contracts.API
        package let userId: String
    }
}

extension Auth0.Path.User {
    public var refreshTokens: Auth0.Path.User.RefreshTokens { .init(contract: contract, userId: userId) }
}

extension Auth0.Path.User.RefreshTokens {
    public func list(includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListRefreshTokensPaginatedResponseContent {
        try await self.contract.users.refreshTokens.list(userId: self.userId, Auth0Contracts4.Users.RefreshTokens.Request.ListQuery(includeTotals: includeTotals, from: from, take: take))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.users.refreshTokens.delete(userId: self.userId) }
}
