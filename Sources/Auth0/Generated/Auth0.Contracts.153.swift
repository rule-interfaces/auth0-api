import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4

extension Auth0.Path.Keys {
    public struct CustomSigning: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Keys {
    public var customSigning: Auth0.Path.Keys.CustomSigning { .init(contract: contract) }
}

extension Auth0.Path.Keys.CustomSigning {
    public func get() async throws(Auth0.Failure) -> Auth0.GetCustomSigningKeysResponseContent { try await self.contract.keys.customSigning.get() }

    public func replace(keys: [Auth0.CustomSigningKeyJWK]) async throws(Auth0.Failure) -> Auth0.SetCustomSigningKeysResponseContent {
        try await self.contract.keys.customSigning.replace(Auth0Contracts3.Keys.CustomSigning.Request.Replace(keys: keys))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.keys.customSigning.delete() }
}
