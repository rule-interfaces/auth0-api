import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0.Path.Keys.Encryption {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let kid: String
    }
}

extension Auth0.Path.Keys.Encryption {
    public func callAsFunction(_ kid: String) -> Auth0.Path.Keys.Encryption.Item { .init(contract: contract, kid: kid) }
}

extension Auth0.Path.Keys.Encryption.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetEncryptionKeyResponseContent { try await self.contract.keys.encryption.get(kid: self.kid) }

    public func update(wrappedKey: String, additional: [String: JSON] = [:]) async throws(Auth0.Failure) -> Auth0.ImportEncryptionKeyResponseContent {
        try await self.contract.keys.encryption.update(kid: self.kid, Auth0Contracts3.Keys.Encryption.Request.Update(wrappedKey: wrappedKey, additional: additional))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.keys.encryption.delete(kid: self.kid) }

    public func wrappingKey() async throws(Auth0.Failure) -> Auth0.CreateEncryptionKeyPublicWrappingResponseContent { try await self.contract.keys.encryption.wrappingKey(kid: self.kid) }
}
