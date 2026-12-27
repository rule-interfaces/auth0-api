import Auth0_Contracts_1
public import Auth0_Types

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public struct TokensStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let tokenId: String
    }
}

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public func tokens(_ tokenId: String) -> Auth0.Path.Connections.Item.ScimConfiguration.TokensStep { .init(contract: contract, id: id, tokenId: tokenId) }
}

extension Auth0.Path.Connections.Item.ScimConfiguration.TokensStep {
    public func delete() async throws(Auth0.Failure) { try await self.contract.connections.scimConfiguration.tokens.delete(id: self.id, tokenId: self.tokenId) }
}
