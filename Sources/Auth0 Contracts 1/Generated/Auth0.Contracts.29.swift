public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Branding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Themes: Themes.Interface, Sendable {
        public protocol Interface {
            var `default`: Auth0Contracts1.Branding.Themes.Default { get }
            func create(_ request: Auth0Contracts1.Branding.Themes.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateBrandingThemeResponseContent
            func get(themeId: String) async throws(Auth0.Failure) -> Auth0.GetBrandingThemeResponseContent
            func update(themeId: String, _ request: Auth0Contracts1.Branding.Themes.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateBrandingThemeResponseContent
            func delete(themeId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Branding.Themes: HTTP.Interface {}

extension Auth0Contracts1.Branding.Themes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/branding/themes"
        HTTP.Body.json(Auth0Contracts1.Branding.Themes.Request.Create.self)
    }
}

extension Auth0Contracts1.Branding.Themes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/branding/themes/default")
        "api/v2/branding/themes"
        \.themeId
    }
}

extension Auth0Contracts1.Branding.Themes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/branding/themes"
        \.themeId
        HTTP.Body.json(Auth0Contracts1.Branding.Themes.Request.Update.self)
    }
}

extension Auth0Contracts1.Branding.Themes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/branding/themes"
        \.themeId
    }
}

extension Auth0Contracts1.Branding.Themes {
    public enum Request {}
}

extension Auth0Contracts1.Branding.Themes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var borders: Auth0.BrandingThemeBorders
        public var colors: Auth0.BrandingThemeColors
        public var fonts: Auth0.BrandingThemeFonts
        public var pageBackground: Auth0.BrandingThemePageBackground
        public var widget: Auth0.BrandingThemeWidget
        @Named("displayName")
        public var displayName: String?
        public var identifiers: Auth0.BrandingThemeIdentifiers?

        @inline(never)
        public init(
            borders: Auth0.BrandingThemeBorders,
            colors: Auth0.BrandingThemeColors,
            fonts: Auth0.BrandingThemeFonts,
            pageBackground: Auth0.BrandingThemePageBackground,
            widget: Auth0.BrandingThemeWidget,
            displayName: String? = nil,
            identifiers: Auth0.BrandingThemeIdentifiers? = nil
        ) {
            self.borders = borders
            self.colors = colors
            self.fonts = fonts
            self.pageBackground = pageBackground
            self.widget = widget
            self.displayName = displayName
            self.identifiers = identifiers
        }
    }
}

extension Auth0Contracts1.Branding.Themes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var borders: Auth0.BrandingThemeBorders
        public var colors: Auth0.BrandingThemeColors
        public var fonts: Auth0.BrandingThemeFonts
        public var pageBackground: Auth0.BrandingThemePageBackground
        public var widget: Auth0.BrandingThemeWidget
        @Named("displayName")
        public var displayName: String?
        public var identifiers: Auth0.BrandingThemeIdentifiers?

        @inline(never)
        public init(
            borders: Auth0.BrandingThemeBorders,
            colors: Auth0.BrandingThemeColors,
            fonts: Auth0.BrandingThemeFonts,
            pageBackground: Auth0.BrandingThemePageBackground,
            widget: Auth0.BrandingThemeWidget,
            displayName: String? = nil,
            identifiers: Auth0.BrandingThemeIdentifiers? = nil
        ) {
            self.borders = borders
            self.colors = colors
            self.fonts = fonts
            self.pageBackground = pageBackground
            self.widget = widget
            self.displayName = displayName
            self.identifiers = identifiers
        }
    }
}
