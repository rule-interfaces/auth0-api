public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branding: Branding.Interface, Sendable {
        public protocol Interface {
            var phone: Auth0Contracts1.Branding.Phone { get }
            var templates: Auth0Contracts1.Branding.Templates { get }
            var themes: Auth0Contracts1.Branding.Themes { get }
            func get() async throws(Auth0.Failure) -> Auth0.GetBrandingResponseContent
            func update(_ request: Auth0Contracts1.Branding.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateBrandingResponseContent
        }
    }
}

extension Auth0Contracts1.Branding: HTTP.Interface {}

extension Auth0Contracts1.Branding.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding"
    }
}

extension Auth0Contracts1.Branding.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/branding"
        HTTP.Body.json(Auth0Contracts1.Branding.Request.Update.self)
    }
}

extension Auth0Contracts1.Branding {
    public enum Request {}
}

extension Auth0Contracts1.Branding.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var colors: Auth0.UpdateBrandingColors?
        public var faviconUrl: String?
        public var logoUrl: String?
        public var font: Auth0.UpdateBrandingFont?

        public init(colors: Auth0.UpdateBrandingColors? = nil, faviconUrl: String? = nil, logoUrl: String? = nil, font: Auth0.UpdateBrandingFont? = nil) {
            self.colors = colors
            self.faviconUrl = faviconUrl
            self.logoUrl = logoUrl
            self.font = font
        }
    }
}
