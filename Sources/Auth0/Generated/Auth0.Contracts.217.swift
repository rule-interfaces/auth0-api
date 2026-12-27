import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path {
    public struct RulesConfigs: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var rulesConfigs: Auth0.Path.RulesConfigs { .init(contract: contract) }
}

extension Auth0.Path.RulesConfigs {
    public func list() async throws(Auth0.Failure) -> [Auth0.RulesConfig] { try await self.contract.rulesConfigs.list() }
}
