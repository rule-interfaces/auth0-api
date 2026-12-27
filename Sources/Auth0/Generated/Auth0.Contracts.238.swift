import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.UserAttributeProfiles.Templates {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.UserAttributeProfiles.Templates {
    public func callAsFunction(_ id: String) -> Auth0.Path.UserAttributeProfiles.Templates.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.UserAttributeProfiles.Templates.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetUserAttributeProfileTemplateResponseContent { try await self.contract.userAttributeProfiles.templates.get(id: self.id) }
}
