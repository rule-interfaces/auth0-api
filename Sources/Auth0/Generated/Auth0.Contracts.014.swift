import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Actions.Action {
    public struct Versions: Sendable {
        package let contract: Auth0Contracts.API
        package let actionId: String
    }
}

extension Auth0.Path.Actions.Action {
    public var versions: Auth0.Path.Actions.Action.Versions { .init(contract: contract, actionId: actionId) }
}

extension Auth0.Path.Actions.Action.Versions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListActionVersionsPaginatedResponseContent {
        try await self.contract.actions.actions.versions.list(actionId: self.actionId, Auth0Contracts1.Actions.Actions.Versions.Request.ListQuery(page: page, perPage: perPage))
    }
}
