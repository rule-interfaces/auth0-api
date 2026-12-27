public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0.Path.Keys {
    public struct Encryption: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Keys {
    public var encryption: Auth0.Path.Keys.Encryption { .init(contract: contract) }
}

extension Auth0.Path.Keys.Encryption {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListEncryptionKeysResponseContent {
        try await self.contract.keys.encryption.list(Auth0Contracts3.Keys.Encryption.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals))
    }

    public func create(type: Auth0Contracts3.Keys.Encryption.Request.Create.TypeValue, additional: [String: JSON] = [:]) async throws(Auth0.Failure) -> Auth0.CreateEncryptionKeyResponseContent {
        try await self.contract.keys.encryption.create(Auth0Contracts3.Keys.Encryption.Request.Create(type: type, additional: additional))
    }
}
