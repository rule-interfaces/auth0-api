public import Auth0_Types
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Auth0Contracts1.Connections.Clients.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetConnectionEnabledClientsResponseContent
            func update(id: String, _ request: [Auth0Contracts1.Connections.Clients.Request.UpdateBody]) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.Clients: HTTP.Interface {}

extension Auth0Contracts1.Connections.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "clients"
        HTTP.Query.form(Auth0Contracts1.Connections.Clients.Request.GetQuery.self)
    }
}

extension Auth0Contracts1.Connections.Clients.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/connections"
        \.id
        "clients"
        HTTP.Body.json([Auth0Contracts1.Connections.Clients.Request.UpdateBody].self)
    }
}

extension Auth0Contracts1.Connections.Clients {
    public enum Request {}
}

extension Auth0Contracts1.Connections.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var take: Int64?
        public var from: String?

        public init(take: Int64? = nil, from: String? = nil) {
            self.take = take
            self.from = from
        }
    }
}

extension Auth0Contracts1.Connections.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var status: Bool

        public init(clientId: String, status: Bool) {
            self.clientId = clientId
            self.status = status
        }
    }
}
