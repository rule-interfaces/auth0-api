import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path.Anomaly.Blocks.Ips {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: Auth0.AnomalyIPFormatForm
    }
}

extension Auth0.Path.Anomaly.Blocks.Ips {
    public func callAsFunction(_ id: Auth0.AnomalyIPFormatForm) -> Auth0.Path.Anomaly.Blocks.Ips.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Anomaly.Blocks.Ips.Item {
    public func get() async throws(Auth0.Failure) { try await self.contract.anomaly.blocks.ips.get(id: self.id) }

    public func delete() async throws(Auth0.Failure) { try await self.contract.anomaly.blocks.ips.delete(id: self.id) }
}
