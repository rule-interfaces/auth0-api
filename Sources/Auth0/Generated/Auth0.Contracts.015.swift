import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.Actions.Action.Versions {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let actionId: String
        package let id: String
    }
}

extension Auth0.Path.Actions.Action.Versions {
    public func callAsFunction(_ id: String) -> Auth0.Path.Actions.Action.Versions.Item { .init(contract: contract, actionId: actionId, id: id) }
}

extension Auth0.Path.Actions.Action.Versions.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetActionVersionResponseContent { try await self.contract.actions.actions.versions.get(actionId: self.actionId, id: self.id) }

    public func deploy(updateDraft: Bool? = nil) async throws(Auth0.Failure) -> Auth0.DeployActionVersionResponseContent {
        try await self.contract.actions.actions.versions.deploy(actionId: self.actionId, id: self.id, Auth0Contracts1.Actions.Actions.Versions.Request.Deploy(updateDraft: updateDraft))
    }
}
