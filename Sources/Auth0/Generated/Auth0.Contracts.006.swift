import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Actions.Executions {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Actions.Executions {
    public func callAsFunction(_ id: String) -> Auth0.Path.Actions.Executions.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Actions.Executions.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetActionExecutionResponseContent { try await self.contract.actions.executions.get(id: self.id) }
}
