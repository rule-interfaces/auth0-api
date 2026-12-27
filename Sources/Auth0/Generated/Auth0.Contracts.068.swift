import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public struct DefaultMapping: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections.Item.ScimConfiguration {
    public var defaultMapping: Auth0.Path.Connections.Item.ScimConfiguration.DefaultMapping { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item.ScimConfiguration.DefaultMapping {
    public func get() async throws(Auth0.Failure) -> Auth0.GetScimConfigurationDefaultMappingResponseContent { try await self.contract.connections.scimConfiguration.defaultMapping.get(id: self.id) }
}
