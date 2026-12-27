import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Keys {
    public struct Signing: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Keys {
    public var signing: Auth0.Path.Keys.Signing { .init(contract: contract) }
}

extension Auth0.Path.Keys.Signing {
    public func list() async throws(Auth0.Failure) -> [Auth0.SigningKeys] { try await self.contract.keys.signing.list() }
}
