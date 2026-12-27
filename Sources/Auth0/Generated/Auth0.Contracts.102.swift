import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4

extension Auth0.Path.Flows.Vault.Connections {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Flows.Vault.Connections {
    public func callAsFunction(_ id: String) -> Auth0.Path.Flows.Vault.Connections.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Flows.Vault.Connections.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetFlowsVaultConnectionResponseContent { try await self.contract.flows.vault.connections.get(id: self.id) }

    public func update(name: String? = nil, setup: Auth0.UpdateFlowsVaultConnectionSetup? = nil) async throws(Auth0.Failure) -> Auth0.UpdateFlowsVaultConnectionResponseContent {
        try await self.contract.flows.vault.connections.update(id: self.id, Auth0Contracts2.Flows.Vault.Connections.Request.Update(name: name, setup: setup))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.flows.vault.connections.delete(id: self.id) }
}
