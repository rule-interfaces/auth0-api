import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_6

extension Auth0.Path.Actions.TriggersStep {
    public struct Bindings: Sendable {
        package let contract: Auth0Contracts.API
        package let triggerId: String
    }
}

extension Auth0.Path.Actions.TriggersStep {
    public var bindings: Auth0.Path.Actions.TriggersStep.Bindings { .init(contract: contract, triggerId: triggerId) }
}

extension Auth0.Path.Actions.TriggersStep.Bindings {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListActionBindingsPaginatedResponseContent {
        try await self.contract.actions.triggers.bindings.list(triggerId: self.triggerId, Auth0Contracts1.Actions.Triggers.Bindings.Request.ListQuery(page: page, perPage: perPage))
    }

    public func update(bindings: [Auth0.ActionBindingWithRef]? = nil) async throws(Auth0.Failure) -> Auth0.UpdateActionBindingsResponseContent {
        try await self.contract.actions.triggers.bindings.update(triggerId: self.triggerId, Auth0Contracts1.Actions.Triggers.Bindings.Request.Update(bindings: bindings))
    }
}
