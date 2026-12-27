import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Hooks {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Hooks {
    public func callAsFunction(_ id: String) -> Auth0.Path.Hooks.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Hooks.Item {
    public func get(fields: String? = nil) async throws(Auth0.Failure) -> Auth0.GetHookResponseContent {
        try await self.contract.hooks.get(id: self.id, Auth0Contracts3.Hooks.Request.GetQuery(fields: fields))
    }

    public func update(name: String? = nil, script: String? = nil, enabled: Bool? = nil, dependencies: [String: String]? = nil) async throws(Auth0.Failure) -> Auth0.UpdateHookResponseContent {
        try await self.contract.hooks.update(id: self.id, Auth0Contracts3.Hooks.Request.Update(name: name, script: script, enabled: enabled, dependencies: dependencies))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.hooks.delete(id: self.id) }
}
