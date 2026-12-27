public import Auth0_Types
public import Auth0_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.Branding.Themes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetBrandingDefaultThemeResponseContent
        }
    }
}

extension Auth0Contracts1.Branding.Themes.Default: HTTP.Interface {}

extension Auth0Contracts1.Branding.Themes.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding/themes/default"
    }
}
