import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Actions {
    public struct Triggers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Actions {
    public var triggers: Auth0.Path.Actions.Triggers { .init(contract: contract) }
}

extension Auth0.Path.Actions.Triggers {
    public func list() async throws(Auth0.Failure) -> Auth0.ListActionTriggersResponseContent { try await self.contract.actions.triggers.list() }
}
