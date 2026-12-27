public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts4.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveUsers: ActiveUsers.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Double
        }
    }
}

extension Auth0Contracts4.Stats.ActiveUsers: HTTP.Interface {}

extension Auth0Contracts4.Stats.ActiveUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/stats/active-users"
    }
}
