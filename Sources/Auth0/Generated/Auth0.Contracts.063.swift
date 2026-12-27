import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path.Connections.Item.DirectoryProvisioning {
    public struct Synchronizations: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item.DirectoryProvisioning {
    public var synchronizations: Auth0.Path.Connections.Item.DirectoryProvisioning.Synchronizations { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.DirectoryProvisioning.Synchronizations {
    public func create() async throws(Auth0.Failure) -> Auth0.CreateDirectorySynchronizationResponseContent {
        try await self.contract.connections.directoryProvisioning.synchronizations.create(id: self.id)
    }
}
