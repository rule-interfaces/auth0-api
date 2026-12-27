import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public struct Tokens: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public var tokens: Auth0.Path.Connections.Item.ScimConfiguration.Tokens { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.ScimConfiguration.Tokens {
    public func list() async throws(Auth0.Failure) -> [Auth0.ScimTokenItem] { try await self.contract.connections.scimConfiguration.tokens.list(id: self.id) }

    public func create(scopes: [String]? = nil, tokenLifetime: Int64? = nil) async throws(Auth0.Failure) -> Auth0.CreateScimTokenResponseContent {
        try await self.contract.connections.scimConfiguration.tokens.create(
            id: self.id,
            Auth0Contracts1.Connections.ScimConfiguration.Tokens.Request.Create(scopes: scopes, tokenLifetime: tokenLifetime)
        )
    }
}
