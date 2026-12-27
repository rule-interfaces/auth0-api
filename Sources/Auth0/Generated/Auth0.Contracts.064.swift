import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4

extension Auth0.Path.Connections.Item.DirectoryProvisioning {
    public struct SynchronizedGroups: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item.DirectoryProvisioning {
    public var synchronizedGroups: Auth0.Path.Connections.Item.DirectoryProvisioning.SynchronizedGroups { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.DirectoryProvisioning.SynchronizedGroups {
    public func get(from: String? = nil, take: Int64? = nil, q: String? = nil) async throws(Auth0.Failure) -> Auth0.ListSynchronizedGroupsResponseContent {
        try await self.contract.connections.directoryProvisioning.synchronizedGroups.get(
            id: self.id,
            Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.GetQuery(from: from, take: take, q: q)
        )
    }

    public func create(groups: [Auth0.SynchronizedGroupPayload]) async throws(Auth0.Failure) {
        try await self.contract.connections.directoryProvisioning.synchronizedGroups.create(
            id: self.id,
            Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Create(groups: groups)
        )
    }

    public func replace(groups: [Auth0.SynchronizedGroupPayload]) async throws(Auth0.Failure) {
        try await self.contract.connections.directoryProvisioning.synchronizedGroups.replace(
            id: self.id,
            Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Replace(groups: groups)
        )
    }

    public func delete(groups: [Auth0.SynchronizedGroupSelectionId]) async throws(Auth0.Failure) {
        try await self.contract.connections.directoryProvisioning.synchronizedGroups.delete(
            id: self.id,
            Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Delete(groups: groups)
        )
    }
}
