import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Guardian {
    public struct Factors: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian {
    public var factors: Auth0.Path.Guardian.Factors { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors {
    public func list() async throws(Auth0.Failure) -> [Auth0.GuardianFactor] { try await self.contract.guardian.factors.list() }
}
