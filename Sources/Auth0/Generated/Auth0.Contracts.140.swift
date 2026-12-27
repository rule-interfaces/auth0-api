import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let name: String
    }
}

extension Auth0.Path.Guardian.Factors {
    public func callAsFunction(_ name: String) -> Auth0.Path.Guardian.Factors.Item { .init(contract: contract, name: name) }
}

extension Auth0.Path.Guardian.Factors.Item {
    public func replace(enabled: Bool) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorResponseContent {
        try await self.contract.guardian.factors.replace(name: self.name, Auth0Contracts2.Guardian.Factors.Request.Replace(enabled: enabled))
    }
}
