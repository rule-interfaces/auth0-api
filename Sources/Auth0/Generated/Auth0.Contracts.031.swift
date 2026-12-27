import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path {
    public struct Branding: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var branding: Auth0.Path.Branding { .init(contract: contract) }
}

extension Auth0.Path.Branding {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBrandingResponseContent { try await self.contract.branding.get() }

    public func update(
        colors: Auth0.UpdateBrandingColors? = nil,
        faviconUrl: String? = nil,
        logoUrl: String? = nil,
        font: Auth0.UpdateBrandingFont? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateBrandingResponseContent {
        try await self.contract.branding.update(Auth0Contracts1.Branding.Request.Update(colors: colors, faviconUrl: faviconUrl, logoUrl: logoUrl, font: font))
    }
}
