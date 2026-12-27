import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Flow {
    public struct ExecutionsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let flowId: String
        package let executionId: String
    }
}

extension Auth0.Path.Flow {
    public func executions(_ executionId: String) -> Auth0.Path.Flow.ExecutionsStep { .init(contract: contract, flowId: flowId, executionId: executionId) }
}

extension Auth0.Path.Flow.ExecutionsStep {
    public func get(hydrate: [String]? = nil) async throws(Auth0.Failure) -> Auth0.GetFlowExecutionResponseContent {
        try await self.contract.flows.executions.get(flowId: self.flowId, executionId: self.executionId, Auth0Contracts2.Flows.Executions.Request.GetQuery(hydrate: hydrate))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.flows.executions.delete(flowId: self.flowId, executionId: self.executionId) }
}
