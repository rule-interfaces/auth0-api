import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path {
    public struct RefreshTokens: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var refreshTokens: Auth0.Path.RefreshTokens { .init(contract: contract) }
}

extension Auth0.Path.RefreshTokens {
    public func list(
        userId: String,
        clientId: String? = nil,
        from: String? = nil,
        take: Int64? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.GetRefreshTokensPaginatedResponseContent {
        try await self.contract.refreshTokens.list(
            Auth0Contracts3.RefreshTokens.Request.ListQuery(userId: userId, clientId: clientId, from: from, take: take, fields: fields, includeFields: includeFields)
        )
    }
}
