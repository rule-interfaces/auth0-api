public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1.Branding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Phone: Phone.Interface, Sendable {
        public protocol Interface {
            var providers: Auth0Contracts1.Branding.Phone.Providers { get }
            var templates: Auth0Contracts1.Branding.Phone.Templates { get }
        }
    }
}

extension Auth0Contracts1.Branding.Phone: HTTP.Interface {}
