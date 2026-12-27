import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Actions.Modules.Item {
    public struct Actions: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Actions.Modules.Item {
    public var actions: Auth0.Path.Actions.Modules.Item.Actions { .init(contract: contract, id: id) }
}

extension Auth0.Path.Actions.Modules.Item.Actions {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Auth0.Failure) -> Auth0.GetActionModuleActionsResponseContent {
        try await self.contract.actions.modules.actions.get(id: self.id, Auth0Contracts1.Actions.Modules.Actions.Request.GetQuery(page: page, perPage: perPage))
    }
}
