public import Auth0_Types
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Clients.Cimd {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: Auth0Contracts1.Clients.Cimd.Preview.RequestValues.CallAsFunction) async throws(Auth0.Failure) -> Auth0.PreviewCimdMetadataResponseContent
        }
    }
}

extension Auth0Contracts1.Clients.Cimd.Preview: HTTP.Interface {}

extension Auth0Contracts1.Clients.Cimd.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/clients/cimd/preview"
        HTTP.Body.json(Auth0Contracts1.Clients.Cimd.Preview.RequestValues.CallAsFunction.self)
    }
}

extension Auth0Contracts1.Clients.Cimd.Preview {
    public enum RequestValues {}
}

extension Auth0Contracts1.Clients.Cimd.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var externalClientId: String

        public init(externalClientId: String) {
            self.externalClientId = externalClientId
        }
    }
}
