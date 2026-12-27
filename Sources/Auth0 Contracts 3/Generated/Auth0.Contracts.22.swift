public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts3.Organizations.Clients.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationClientsResponseContent
            func create(id: String, _ request: Auth0Contracts3.Organizations.Clients.Request.Create) async throws(Auth0.Failure) -> [Auth0.OrganizationClient]
            func delete(id: String, _ request: Auth0Contracts3.Organizations.Clients.Request.Delete) async throws(Auth0.Failure)
            func get(id: String, clientId: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationClientResponseContent
            func update(id: String, clientId: String, _ request: Auth0Contracts3.Organizations.Clients.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationClientResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Clients: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "clients"
        HTTP.Query.form(Auth0Contracts3.Organizations.Clients.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Clients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "clients"
        HTTP.Body.json(Auth0Contracts3.Organizations.Clients.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "clients"
        HTTP.Body.json(Auth0Contracts3.Organizations.Clients.Request.Delete.self)
    }
}

extension Auth0Contracts3.Organizations.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "clients"
        \.clientId
    }
}

extension Auth0Contracts3.Organizations.Clients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/organizations"
        \.id
        "clients"
        \.clientId
        HTTP.Body.json(Auth0Contracts3.Organizations.Clients.Request.Update.self)
    }
}

extension Auth0Contracts3.Organizations.Clients {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts3.Organizations.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clients: [Auth0.CreateOrganizationClientRequestItem]

        public init(clients: [Auth0.CreateOrganizationClientRequestItem]) {
            self.clients = clients
        }
    }
}

extension Auth0Contracts3.Organizations.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var clients: [String]

        public init(clients: [String]) {
            self.clients = clients
        }
    }
}

extension Auth0Contracts3.Organizations.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var useForMemberAccess: Bool?

        public init(useForMemberAccess: Bool? = nil) {
            self.useForMemberAccess = useForMemberAccess
        }
    }
}
