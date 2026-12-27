public import Auth0_Types

extension Auth0.Path.Actions {
    public struct TriggersStep: Sendable {
        package let contract: Auth0Contracts.API
        package let triggerId: String
    }
}

extension Auth0.Path.Actions {
    public func triggers(_ triggerId: String) -> Auth0.Path.Actions.TriggersStep { .init(contract: contract, triggerId: triggerId) }
}
