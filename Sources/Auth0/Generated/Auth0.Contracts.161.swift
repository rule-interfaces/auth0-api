import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Keys.Signing {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let kid: String
    }
}

extension Auth0.Path.Keys.Signing {
    public func callAsFunction(_ kid: String) -> Auth0.Path.Keys.Signing.Item { .init(contract: contract, kid: kid) }
}

extension Auth0.Path.Keys.Signing.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSigningKeysResponseContent { try await self.contract.keys.signing.get(kid: self.kid) }
}
