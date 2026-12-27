public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticators: Authenticators.Interface, Sendable {
        public protocol Interface {
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users.Authenticators: HTTP.Interface {}

extension Auth0Contracts4.Users.Authenticators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.id
        "authenticators"
    }
}
