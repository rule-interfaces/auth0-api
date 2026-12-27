public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.Status: HTTP.Interface {}

extension Auth0Contracts1.Connections.Status.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "status"
    }
}
