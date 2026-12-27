import Auth0_Contracts_3
public import Auth0_Types

extension Auth0.Path.RefreshTokens {
    public struct Revoke: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.RefreshTokens {
    public var revoke: Auth0.Path.RefreshTokens.Revoke { .init(contract: contract) }
}

extension Auth0.Path.RefreshTokens.Revoke {
    public func callAsFunction(ids: [String]? = nil, userId: String? = nil, clientId: String? = nil, audience: String? = nil) async throws(Auth0.Failure) {
        try await self.contract.refreshTokens.revoke(Auth0Contracts3.RefreshTokens.Revoke.RequestValues.CallAsFunction(ids: ids, userId: userId, clientId: clientId, audience: audience))
    }
}
