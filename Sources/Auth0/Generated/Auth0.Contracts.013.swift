public import Auth0_Types

extension Auth0.Path.Actions {
    public struct Action: Sendable {
        package let contract: Auth0Contracts.API
        package let actionId: String
    }
}

extension Auth0.Path.Actions {
    public func action(_ actionId: String) -> Auth0.Path.Actions.Action { .init(contract: contract, actionId: actionId) }
}
