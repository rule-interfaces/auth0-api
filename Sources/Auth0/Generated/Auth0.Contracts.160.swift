import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Keys.Signing {
    public struct Rotate: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Keys.Signing {
    public var rotate: Auth0.Path.Keys.Signing.Rotate { .init(contract: contract) }
}

extension Auth0.Path.Keys.Signing.Rotate {
    public func callAsFunction() async throws(Auth0.Failure) -> Auth0.RotateSigningKeysResponseContent { try await self.contract.keys.signing.rotate() }
}
