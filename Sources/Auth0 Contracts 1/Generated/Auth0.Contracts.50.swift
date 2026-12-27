public import Auth0_Types
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.Connections.ScimConfiguration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultMapping: DefaultMapping.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetScimConfigurationDefaultMappingResponseContent
        }
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.DefaultMapping: HTTP.Interface {}

extension Auth0Contracts1.Connections.ScimConfiguration.DefaultMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "scim-configuration/default-mapping"
    }
}
