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

extension Auth0Contracts4.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts4.Roles.Users.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListRoleUsersResponseContent
            func create(id: String, _ request: Auth0Contracts4.Roles.Users.Request.Create) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Roles.Users: HTTP.Interface {}

extension Auth0Contracts4.Roles.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        \.id
        "users"
        HTTP.Query.form(Auth0Contracts4.Roles.Users.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Roles.Users.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        \.id
        "users"
        HTTP.Body.json(Auth0Contracts4.Roles.Users.Request.Create.self)
    }
}

extension Auth0Contracts4.Roles.Users {
    public enum Request {}
}

extension Auth0Contracts4.Roles.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) {
            self.perPage = perPage
            self.page = page
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts4.Roles.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var users: [String]

        public init(users: [String]) {
            self.users = users
        }
    }
}
