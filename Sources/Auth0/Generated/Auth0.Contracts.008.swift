import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5

extension Auth0.Path.Actions.Modules {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Actions.Modules {
    public func callAsFunction(_ id: String) -> Auth0.Path.Actions.Modules.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Actions.Modules.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetActionModuleResponseContent { try await self.contract.actions.modules.get(id: self.id) }

    public func update(
        code: String? = nil,
        secrets: [Auth0.ActionModuleSecretRequest]? = nil,
        dependencies: [Auth0.ActionModuleDependencyRequest]? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateActionModuleResponseContent {
        try await self.contract.actions.modules.update(id: self.id, Auth0Contracts1.Actions.Modules.Request.Update(code: code, secrets: secrets, dependencies: dependencies))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.actions.modules.delete(id: self.id) }

    public func rollback(moduleVersionId: String) async throws(Auth0.Failure) -> Auth0.RollbackActionModuleResponseContent {
        try await self.contract.actions.modules.rollback(id: self.id, Auth0Contracts1.Actions.Modules.Request.Rollback(moduleVersionId: moduleVersionId))
    }
}
