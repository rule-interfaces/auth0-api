import Auth0_Contracts_3
public import Auth0_Types

extension Auth0.Path.Keys.Encryption {
    public struct Rekey: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Keys.Encryption {
    public var rekey: Auth0.Path.Keys.Encryption.Rekey { .init(contract: contract) }
}

extension Auth0.Path.Keys.Encryption.Rekey {
    public func callAsFunction() async throws(Auth0.Failure) { try await self.contract.keys.encryption.rekey() }
}
