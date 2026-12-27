public import Auth0_Types
public import Auth0_Types_6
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

extension Auth0Contracts3.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                userId: String,
                _ query: Auth0Contracts3.Organizations.Members.Roles.Request.ListQuery
            ) async throws(Auth0.Failure) -> Auth0.ListOrganizationMemberRolesResponseContent
            func create(id: String, userId: String, _ request: Auth0Contracts3.Organizations.Members.Roles.Request.Create) async throws(Auth0.Failure)
            func delete(id: String, userId: String, _ request: Auth0Contracts3.Organizations.Members.Roles.Request.Delete) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.Members.Roles: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Members.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "members"
        \.userId
        "roles"
        HTTP.Query.form(Auth0Contracts3.Organizations.Members.Roles.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Members.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "members"
        \.userId
        "roles"
        HTTP.Body.json(Auth0Contracts3.Organizations.Members.Roles.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.Members.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "members"
        \.userId
        "roles"
        HTTP.Body.json(Auth0Contracts3.Organizations.Members.Roles.Request.Delete.self)
    }
}

extension Auth0Contracts3.Organizations.Members.Roles {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Members.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts3.Organizations.Members.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roles: [String]

        public init(roles: [String]) {
            self.roles = roles
        }
    }
}

extension Auth0Contracts3.Organizations.Members.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var roles: [String]

        public init(roles: [String]) {
            self.roles = roles
        }
    }
}
