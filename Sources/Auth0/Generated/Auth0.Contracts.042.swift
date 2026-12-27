import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_5

extension Auth0.Path.Branding {
    public struct ThemesStep: Sendable {
        package let contract: Auth0Contracts.API
        package let themeId: String
    }
}

extension Auth0.Path.Branding {
    public func themes(_ themeId: String) -> Auth0.Path.Branding.ThemesStep { .init(contract: contract, themeId: themeId) }
}

extension Auth0.Path.Branding.ThemesStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBrandingThemeResponseContent { try await self.contract.branding.themes.get(themeId: self.themeId) }

    public func update(
        borders: Auth0.BrandingThemeBorders,
        colors: Auth0.BrandingThemeColors,
        fonts: Auth0.BrandingThemeFonts,
        pageBackground: Auth0.BrandingThemePageBackground,
        widget: Auth0.BrandingThemeWidget,
        displayName: String? = nil,
        identifiers: Auth0.BrandingThemeIdentifiers? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateBrandingThemeResponseContent {
        try await self.contract.branding.themes.update(
            themeId: self.themeId,
            Auth0Contracts1.Branding.Themes.Request.Update(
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

    public func delete() async throws(Auth0.Failure) { try await self.contract.branding.themes.delete(themeId: self.themeId) }
}
