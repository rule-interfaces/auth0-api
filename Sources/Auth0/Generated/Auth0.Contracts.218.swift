import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.RulesConfigs {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let key: String
    }
}

extension Auth0.Path.RulesConfigs {
    public func callAsFunction(_ key: String) -> Auth0.Path.RulesConfigs.Item { .init(contract: contract, key: key) }
}

extension Auth0.Path.RulesConfigs.Item {
    public func replace(value: String) async throws(Auth0.Failure) -> Auth0.SetRulesConfigResponseContent {
        try await self.contract.rulesConfigs.replace(key: self.key, Auth0Contracts4.RulesConfigs.Request.Replace(value: value))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.rulesConfigs.delete(key: self.key) }
}
