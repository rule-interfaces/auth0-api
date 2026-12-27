import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5

extension Auth0.Path {
    public struct Rules: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var rules: Auth0.Path.Rules { .init(contract: contract) }
}

extension Auth0.Path.Rules {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        enabled: Bool? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListRulesResponseContent {
        try await self.contract.rules.list(
            Auth0Contracts4.Rules.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, enabled: enabled, fields: fields, includeFields: includeFields)
        )
    }

    public func create(name: String, script: String, order: Double? = nil, enabled: Bool? = nil) async throws(Auth0.Failure) -> Auth0.CreateRuleResponseContent {
        try await self.contract.rules.create(Auth0Contracts4.Rules.Request.Create(name: name, script: script, order: order, enabled: enabled))
    }
}
