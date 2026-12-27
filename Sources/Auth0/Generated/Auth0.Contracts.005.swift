public import Auth0_Types

extension Auth0.Path.Actions {
    public struct Executions: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Actions {
    public var executions: Auth0.Path.Actions.Executions { .init(contract: contract) }
}
