import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.ConnectionProfiles.Templates {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.ConnectionProfiles.Templates {
    public func callAsFunction(_ id: String) -> Auth0.Path.ConnectionProfiles.Templates.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.ConnectionProfiles.Templates.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetConnectionProfileTemplateResponseContent { try await self.contract.connectionProfiles.templates.get(id: self.id) }
}
