public import Auth0_Types
public import Auth0_Types_5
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

extension Auth0Contracts2.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts2.Groups.Roles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListGroupRolesResponseContent
            func create(id: String, _ request: Auth0Contracts2.Groups.Roles.Request.Create) async throws(Auth0.Failure)
            func delete(id: String, _ request: Auth0Contracts2.Groups.Roles.Request.Delete) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Groups.Roles: HTTP.Interface {}

extension Auth0Contracts2.Groups.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/groups"
        \.id
        "roles"
        HTTP.Query.form(Auth0Contracts2.Groups.Roles.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Groups.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/groups"
        \.id
        "roles"
        HTTP.Body.json(Auth0Contracts2.Groups.Roles.Request.Create.self)
    }
}

extension Auth0Contracts2.Groups.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/groups"
        \.id
        "roles"
        HTTP.Body.json(Auth0Contracts2.Groups.Roles.Request.Delete.self)
    }
}

extension Auth0Contracts2.Groups.Roles {
    public enum Request {}
}

extension Auth0Contracts2.Groups.Roles.Request {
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

extension Auth0Contracts2.Groups.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roles: [String]

        public init(roles: [String]) {
            self.roles = roles
        }
    }
}

extension Auth0Contracts2.Groups.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var roles: [String]

        public init(roles: [String]) {
            self.roles = roles
        }
    }
}
