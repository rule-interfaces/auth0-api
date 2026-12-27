public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4

extension Auth0.Path.Connections.Item {
    public struct DirectoryProvisioning: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item {
    public var directoryProvisioning: Auth0.Path.Connections.Item.DirectoryProvisioning { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.DirectoryProvisioning {
    public func get() async throws(Auth0.Failure) -> Auth0.GetDirectoryProvisioningResponseContent { try await self.contract.connections.directoryProvisioning.get(id: self.id) }

    public func create(
        mapping: [Auth0.DirectoryProvisioningMappingItem]? = nil,
        synchronizeAutomatically: Bool? = nil,
        synchronizeGroups: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create.SynchronizeGroups? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateDirectoryProvisioningResponseContent {
        try await self.contract.connections.directoryProvisioning.create(
            id: self.id,
            Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create(mapping: mapping, synchronizeAutomatically: synchronizeAutomatically, synchronizeGroups: synchronizeGroups)
        )
    }

    public func update(
        mapping: [Auth0.DirectoryProvisioningMappingItem]? = nil,
        synchronizeAutomatically: Bool? = nil,
        synchronizeGroups: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update.SynchronizeGroups? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateDirectoryProvisioningResponseContent {
        try await self.contract.connections.directoryProvisioning.update(
            id: self.id,
            Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update(mapping: mapping, synchronizeAutomatically: synchronizeAutomatically, synchronizeGroups: synchronizeGroups)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.connections.directoryProvisioning.delete(id: self.id) }
}
