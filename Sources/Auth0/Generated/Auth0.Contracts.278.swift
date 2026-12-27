import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Flow {
    public struct Executions: Sendable {
        package let contract: Auth0Contracts.API
        package let flowId: String
    }
}

extension Auth0.Path.Flow {
    public var executions: Auth0.Path.Flow.Executions { .init(contract: contract, flowId: flowId) }
}

extension Auth0.Path.Flow.Executions {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.GetFlowsExecutionsResponseContent {
        try await self.contract.flows.executions.list(
            flowId: self.flowId,
            Auth0Contracts2.Flows.Executions.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, from: from, take: take)
        )
    }
}
