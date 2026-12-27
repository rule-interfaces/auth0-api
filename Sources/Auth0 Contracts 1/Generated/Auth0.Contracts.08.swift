public import Auth0_Types
public import Auth0_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Triggers: Triggers.Interface, Sendable {
        public protocol Interface {
            var bindings: Auth0Contracts1.Actions.Triggers.Bindings { get }
            func list() async throws(Auth0.Failure) -> Auth0.ListActionTriggersResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Triggers: HTTP.Interface {}

extension Auth0Contracts1.Actions.Triggers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/triggers"
    }
}
