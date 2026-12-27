public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var members: Auth0Contracts3.Organizations.Roles.Members { get }
            var groups: Auth0Contracts3.Organizations.Roles.Groups { get }
        }
    }
}

extension Auth0Contracts3.Organizations.Roles: HTTP.Interface {}
