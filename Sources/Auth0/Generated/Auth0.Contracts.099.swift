import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path {
    public struct Flows: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var flows: Auth0.Path.Flows { .init(contract: contract) }
}

extension Auth0.Path.Flows {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        hydrate: [String]? = nil,
        synchronous: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListFlowsResponseContent {
        try await self.contract.flows.list(Auth0Contracts2.Flows.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, hydrate: hydrate, synchronous: synchronous))
    }

    public func create(name: String, actions: [Auth0.FlowAction]? = nil) async throws(Auth0.Failure) -> Auth0.CreateFlowResponseContent {
        try await self.contract.flows.create(Auth0Contracts2.Flows.Request.Create(name: name, actions: actions))
    }
}
