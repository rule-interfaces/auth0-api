public import Auth0_Types
public import Auth0_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Name: Name.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationByNameResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Name: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Name.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations/name"
        \.name
    }
}
