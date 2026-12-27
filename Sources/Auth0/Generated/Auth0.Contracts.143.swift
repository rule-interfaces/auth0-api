public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5

extension Auth0.Path {
    public struct Hooks: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var hooks: Auth0.Path.Hooks { .init(contract: contract) }
}

extension Auth0.Path.Hooks {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        enabled: Bool? = nil,
        fields: String? = nil,
        triggerId: Auth0Contracts3.Hooks.Request.ListQuery.TriggerId? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListHooksResponseContent {
        try await self.contract.hooks.list(Auth0Contracts3.Hooks.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, enabled: enabled, fields: fields, triggerId: triggerId))
    }

    public func create(
        name: String,
        script: String,
        triggerId: Auth0Contracts3.Hooks.Request.Create.TriggerId,
        enabled: Bool? = nil,
        dependencies: [String: String]? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateHookResponseContent {
        try await self.contract.hooks.create(Auth0Contracts3.Hooks.Request.Create(name: name, script: script, triggerId: triggerId, enabled: enabled, dependencies: dependencies))
    }
}
