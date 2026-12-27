import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Branding.Themes {
    public struct Default: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding.Themes {
    public var `default`: Auth0.Path.Branding.Themes.Default { .init(contract: contract) }
}

extension Auth0.Path.Branding.Themes.Default {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBrandingDefaultThemeResponseContent { try await self.contract.branding.themes.`default`.get() }
}
