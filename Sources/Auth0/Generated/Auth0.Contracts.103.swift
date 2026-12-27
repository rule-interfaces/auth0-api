public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Flows {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Flows {
    public func callAsFunction(_ id: String) -> Auth0.Path.Flows.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Flows.Item {
    public func get(hydrate: [Auth0Contracts2.Flows.Request.GetQuery.Hydrate]? = nil) async throws(Auth0.Failure) -> Auth0.GetFlowResponseContent {
        try await self.contract.flows.get(id: self.id, Auth0Contracts2.Flows.Request.GetQuery(hydrate: hydrate))
    }

    public func update(name: String? = nil, actions: [Auth0.FlowAction]? = nil) async throws(Auth0.Failure) -> Auth0.UpdateFlowResponseContent {
        try await self.contract.flows.update(id: self.id, Auth0Contracts2.Flows.Request.Update(name: name, actions: actions))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.flows.delete(id: self.id) }
}
