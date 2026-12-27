import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import JSON

extension Auth0.Path.Agents {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Agents {
    public func callAsFunction(_ id: String) -> Auth0.Path.Agents.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Agents.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.AgentResponseContent { try await self.contract.agents.get(id: self.id) }

    public func update(name: String? = nil, metadata: JSON? = nil) async throws(Auth0.Failure) -> Auth0.AgentResponseContent {
        try await self.contract.agents.update(id: self.id, Auth0Contracts1.Agents.Request.Update(name: name, metadata: metadata))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.agents.delete(id: self.id) }
}
