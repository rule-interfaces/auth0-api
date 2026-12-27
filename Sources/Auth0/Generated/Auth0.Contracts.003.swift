public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_6

extension Auth0.Path.Actions {
    public struct Actions: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Actions {
    public var actions: Auth0.Path.Actions.Actions { .init(contract: contract) }
}

extension Auth0.Path.Actions.Actions {
    public func list(
        triggerId: Auth0Contracts1.Actions.Actions.Request.ListQuery.TriggerId? = nil,
        actionName: String? = nil,
        deployed: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        installed: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListActionsPaginatedResponseContent {
        try await self.contract.actions.actions.list(
            Auth0Contracts1.Actions.Actions.Request.ListQuery(triggerId: triggerId, actionName: actionName, deployed: deployed, page: page, perPage: perPage, installed: installed)
        )
    }

    public func create(
        name: String,
        supportedTriggers: [Auth0.ActionTrigger],
        code: String? = nil,
        dependencies: [Auth0.ActionVersionDependency]? = nil,
        runtime: String? = nil,
        secrets: [Auth0.ActionSecretRequest]? = nil,
        modules: [Auth0.ActionModuleReference]? = nil,
        deploy: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateActionResponseContent {
        try await self.contract.actions.actions.create(
            Auth0Contracts1.Actions.Actions.Request.Create(
                name: name,
                supportedTriggers: supportedTriggers,
                code: code,
                dependencies: dependencies,
                runtime: runtime,
                secrets: secrets,
                modules: modules,
                deploy: deploy
            )
        )
    }
}
