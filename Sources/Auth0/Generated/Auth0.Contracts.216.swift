import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Rules {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Rules {
    public func callAsFunction(_ id: String) -> Auth0.Path.Rules.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Rules.Item {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetRuleResponseContent {
        try await self.contract.rules.get(id: self.id, Auth0Contracts4.Rules.Request.GetQuery(fields: fields, includeFields: includeFields))
    }

    public func update(script: String? = nil, name: String? = nil, order: Double? = nil, enabled: Bool? = nil) async throws(Auth0.Failure) -> Auth0.UpdateRuleResponseContent {
        try await self.contract.rules.update(id: self.id, Auth0Contracts4.Rules.Request.Update(script: script, name: name, order: order, enabled: enabled))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.rules.delete(id: self.id) }
}
