import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Keys.Signing.Item {
    public struct Revoke: Sendable {
        package let contract: Auth0Contracts.API
        package let kid: String
    }
}

extension Auth0.Path.Keys.Signing.Item {
    public var revoke: Auth0.Path.Keys.Signing.Item.Revoke { .init(contract: contract, kid: kid) }
}

extension Auth0.Path.Keys.Signing.Item.Revoke {
    public func callAsFunction() async throws(Auth0.Failure) -> Auth0.RevokedSigningKeysResponseContent { try await self.contract.keys.signing.revoke(kid: self.kid) }
}
