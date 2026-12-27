import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5

extension Auth0.Path.Flows.Vault {
    public struct Connections: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Flows.Vault {
    public var connections: Auth0.Path.Flows.Vault.Connections { .init(contract: contract) }
}

extension Auth0.Path.Flows.Vault.Connections {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListFlowsVaultConnectionsResponseContent {
        try await self.contract.flows.vault.connections.list(Auth0Contracts2.Flows.Vault.Connections.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals))
    }

    public func create(_ request: Auth0.CreateFlowsVaultConnectionRequestContent) async throws(Auth0.Failure) -> Auth0.CreateFlowsVaultConnectionResponseContent {
        try await self.contract.flows.vault.connections.create(request)
    }
}
