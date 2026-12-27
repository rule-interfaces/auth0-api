public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1.Branding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var universalLogin: Auth0Contracts1.Branding.Templates.UniversalLogin { get }
        }
    }
}

extension Auth0Contracts1.Branding.Templates: HTTP.Interface {}
