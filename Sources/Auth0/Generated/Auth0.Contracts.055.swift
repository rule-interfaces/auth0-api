import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.ConnectionProfiles {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.ConnectionProfiles {
    public var templates: Auth0.Path.ConnectionProfiles.Templates { .init(contract: contract) }
}

extension Auth0.Path.ConnectionProfiles.Templates {
    public func get() async throws(Auth0.Failure) -> Auth0.ListConnectionProfileTemplateResponseContent { try await self.contract.connectionProfiles.templates.get() }
}
