public import Auth0_Types
public import Auth0_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.Connections.DirectoryProvisioning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Synchronizations: Synchronizations.Interface, Sendable {
        public protocol Interface {
            func create(id: String) async throws(Auth0.Failure) -> Auth0.CreateDirectorySynchronizationResponseContent
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Synchronizations: HTTP.Interface {}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Synchronizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "directory-provisioning/synchronizations"
    }
}
