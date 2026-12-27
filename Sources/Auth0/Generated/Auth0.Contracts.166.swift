import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Logs {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Logs {
    public func callAsFunction(_ id: String) -> Auth0.Path.Logs.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Logs.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetLogResponseContent { try await self.contract.logs.get(id: self.id) }
}
