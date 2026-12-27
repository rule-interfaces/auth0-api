import Auth0_Contracts_2
public import Auth0_Types

extension Auth0.Path.DeviceCredentials {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.DeviceCredentials {
    public func callAsFunction(_ id: String) -> Auth0.Path.DeviceCredentials.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.DeviceCredentials.Item {
    public func delete() async throws(Auth0.Failure) { try await self.contract.deviceCredentials.delete(id: self.id) }
}
