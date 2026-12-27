import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.UserAttributeProfiles {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.UserAttributeProfiles {
    public var templates: Auth0.Path.UserAttributeProfiles.Templates { .init(contract: contract) }
}

extension Auth0.Path.UserAttributeProfiles.Templates {
    public func get() async throws(Auth0.Failure) -> Auth0.ListUserAttributeProfileTemplateResponseContent { try await self.contract.userAttributeProfiles.templates.get() }
}
