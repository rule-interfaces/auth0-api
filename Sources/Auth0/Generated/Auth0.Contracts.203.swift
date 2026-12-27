import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4
public import JSON

extension Auth0.Path.RefreshTokens {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.RefreshTokens {
    public func callAsFunction(_ id: String) -> Auth0.Path.RefreshTokens.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.RefreshTokens.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetRefreshTokenResponseContent { try await self.contract.refreshTokens.get(id: self.id) }

    public func update(refreshTokenMetadata: JSON? = nil) async throws(Auth0.Failure) -> Auth0.UpdateRefreshTokenResponseContent {
        try await self.contract.refreshTokens.update(id: self.id, Auth0Contracts3.RefreshTokens.Request.Update(refreshTokenMetadata: refreshTokenMetadata))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.refreshTokens.delete(id: self.id) }
}
