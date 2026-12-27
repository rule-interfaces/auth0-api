import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4

extension Auth0.Path.Branding {
    public struct Themes: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding {
    public var themes: Auth0.Path.Branding.Themes { .init(contract: contract) }
}

extension Auth0.Path.Branding.Themes {
    public func create(
        borders: Auth0.BrandingThemeBorders,
        colors: Auth0.BrandingThemeColors,
        fonts: Auth0.BrandingThemeFonts,
        pageBackground: Auth0.BrandingThemePageBackground,
        widget: Auth0.BrandingThemeWidget,
        displayName: String? = nil,
        identifiers: Auth0.BrandingThemeIdentifiers? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateBrandingThemeResponseContent {
        try await self.contract.branding.themes.create(
            Auth0Contracts1.Branding.Themes.Request.Create(
                borders: borders,
                colors: colors,
                fonts: fonts,
                pageBackground: pageBackground,
                widget: widget,
                displayName: displayName,
                identifiers: identifiers
            )
        )
    }
}
