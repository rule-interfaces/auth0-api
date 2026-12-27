import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Jobs {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Jobs {
    public func callAsFunction(_ id: String) -> Auth0.Path.Jobs.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Jobs.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetJobResponseContent { try await self.contract.jobs.get(id: self.id) }
}
