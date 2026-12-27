public import Auth0_Types
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.ConnectionProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.ListConnectionProfileTemplateResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetConnectionProfileTemplateResponseContent
        }
    }
}

extension Auth0Contracts1.ConnectionProfiles.Templates: HTTP.Interface {}

extension Auth0Contracts1.ConnectionProfiles.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connection-profiles/templates"
    }
}

extension Auth0Contracts1.ConnectionProfiles.Templates.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connection-profiles/templates"
        \.id
    }
}
