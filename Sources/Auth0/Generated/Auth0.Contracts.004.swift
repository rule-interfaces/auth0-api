import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import Auth0_Types_6
public import JSON

extension Auth0.Path.Actions.Actions {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Actions.Actions {
    public func callAsFunction(_ id: String) -> Auth0.Path.Actions.Actions.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Actions.Actions.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetActionResponseContent { try await self.contract.actions.actions.get(id: self.id) }

    public func update(
        name: String? = nil,
        supportedTriggers: [Auth0.ActionTrigger]? = nil,
        code: String? = nil,
        dependencies: [Auth0.ActionVersionDependency]? = nil,
        runtime: String? = nil,
        secrets: [Auth0.ActionSecretRequest]? = nil,
        modules: [Auth0.ActionModuleReference]? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateActionResponseContent {
        try await self.contract.actions.actions.update(
            id: self.id,
            Auth0Contracts1.Actions.Actions.Request.Update(
                name: name,
                supportedTriggers: supportedTriggers,
                code: code,
                dependencies: dependencies,
                runtime: runtime,
                secrets: secrets,
                modules: modules
            )
        )
    }

    public func delete(force: Bool? = nil) async throws(Auth0.Failure) {
        try await self.contract.actions.actions.delete(id: self.id, Auth0Contracts1.Actions.Actions.Request.DeleteQuery(force: force))
    }

    public func deploy() async throws(Auth0.Failure) -> Auth0.DeployActionResponseContent { try await self.contract.actions.actions.deploy(id: self.id) }

    public func test(payload: JSON) async throws(Auth0.Failure) -> Auth0.TestActionResponseContent {
        try await self.contract.actions.actions.test(id: self.id, Auth0Contracts1.Actions.Actions.Request.Test(payload: payload))
    }
}
