public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts4.Users.Multifactor.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvalidateRememberBrowser: InvalidateRememberBrowser.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users.Multifactor.Actions.InvalidateRememberBrowser: HTTP.Interface {}

extension Auth0Contracts4.Users.Multifactor.Actions.InvalidateRememberBrowser.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        \.id
        "multifactor/actions/invalidate-remember-browser"
    }
}
