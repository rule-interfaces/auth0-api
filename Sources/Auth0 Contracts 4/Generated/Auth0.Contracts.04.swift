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

extension Auth0Contracts4.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Auth0Contracts4.Roles.Groups.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.ListRoleGroupsResponseContent
            func create(id: String, _ request: Auth0Contracts4.Roles.Groups.Request.Create) async throws(Auth0.Failure)
            func delete(id: String, _ request: Auth0Contracts4.Roles.Groups.Request.Delete) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Roles.Groups: HTTP.Interface {}

extension Auth0Contracts4.Roles.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        \.id
        "groups"
        HTTP.Query.form(Auth0Contracts4.Roles.Groups.Request.GetQuery.self)
    }
}

extension Auth0Contracts4.Roles.Groups.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        \.id
        "groups"
        HTTP.Body.json(Auth0Contracts4.Roles.Groups.Request.Create.self)
    }
}

extension Auth0Contracts4.Roles.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/roles"
        \.id
        "groups"
        HTTP.Body.json(Auth0Contracts4.Roles.Groups.Request.Delete.self)
    }
}

extension Auth0Contracts4.Roles.Groups {
    public enum Request {}
}

extension Auth0Contracts4.Roles.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts4.Roles.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var groups: [String]

        public init(groups: [String]) {
            self.groups = groups
        }
    }
}

extension Auth0Contracts4.Roles.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var groups: [String]

        public init(groups: [String]) {
            self.groups = groups
        }
    }
}
