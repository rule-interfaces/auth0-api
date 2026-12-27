import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4

extension Auth0.Path.Connections.Item {
    public struct ScimConfiguration: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item {
    public var scimConfiguration: Auth0.Path.Connections.Item.ScimConfiguration { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public func get() async throws(Auth0.Failure) -> Auth0.GetScimConfigurationResponseContent { try await self.contract.connections.scimConfiguration.get(id: self.id) }

    public func create(userIdAttribute: String? = nil, mapping: [Auth0.ScimMappingItem]? = nil) async throws(Auth0.Failure) -> Auth0.CreateScimConfigurationResponseContent {
        try await self.contract.connections.scimConfiguration.create(id: self.id, Auth0Contracts1.Connections.ScimConfiguration.Request.Create(userIdAttribute: userIdAttribute, mapping: mapping))
    }

    public func update(userIdAttribute: String, mapping: [Auth0.ScimMappingItem]) async throws(Auth0.Failure) -> Auth0.UpdateScimConfigurationResponseContent {
        try await self.contract.connections.scimConfiguration.update(id: self.id, Auth0Contracts1.Connections.ScimConfiguration.Request.Update(userIdAttribute: userIdAttribute, mapping: mapping))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.connections.scimConfiguration.delete(id: self.id) }
}
