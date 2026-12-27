public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBrandingDefaultThemeResponseContent: Hashable, Sendable, JSON.Coded {
        public var borders: Auth0.BrandingThemeBorders
        public var colors: Auth0.BrandingThemeColors
        @Named("displayName")
        public var displayName: String
        public var fonts: Auth0.BrandingThemeFonts
        public var pageBackground: Auth0.BrandingThemePageBackground
        @Named("themeId")
        public var themeId: String
        public var widget: Auth0.BrandingThemeWidget
        public var identifiers: Auth0.BrandingThemeIdentifiers?

        public init(
            borders: Auth0.BrandingThemeBorders,
            colors: Auth0.BrandingThemeColors,
            displayName: String,
            fonts: Auth0.BrandingThemeFonts,
            pageBackground: Auth0.BrandingThemePageBackground,
            themeId: String,
            widget: Auth0.BrandingThemeWidget,
            identifiers: Auth0.BrandingThemeIdentifiers? = nil
        ) {
            self.borders = borders
            self.colors = colors
            self.displayName = displayName
            self.fonts = fonts
            self.pageBackground = pageBackground
            self.themeId = themeId
            self.widget = widget
            self.identifiers = identifiers
        }
    }
}
