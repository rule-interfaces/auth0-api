public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var settings: Auth0Contracts4.Tenants.Settings { get }
        }
    }
}

extension Auth0Contracts4.Tenants: HTTP.Interface {}
