public import Auth0_Types
public import Auth0_Types_2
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
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts4.Roles.Permissions.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListRolePermissionsResponseContent
            func create(id: String, _ request: Auth0Contracts4.Roles.Permissions.Request.Create) async throws(Auth0.Failure)
            func delete(id: String, _ request: Auth0Contracts4.Roles.Permissions.Request.Delete) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Roles.Permissions: HTTP.Interface {}

extension Auth0Contracts4.Roles.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        \.id
        "permissions"
        HTTP.Query.form(Auth0Contracts4.Roles.Permissions.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Roles.Permissions.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        \.id
        "permissions"
        HTTP.Body.json(Auth0Contracts4.Roles.Permissions.Request.Create.self)
    }
}

extension Auth0Contracts4.Roles.Permissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/roles"
        \.id
        "permissions"
        HTTP.Body.json(Auth0Contracts4.Roles.Permissions.Request.Delete.self)
    }
}

extension Auth0Contracts4.Roles.Permissions {
    public enum Request {}
}

extension Auth0Contracts4.Roles.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includeTotals: Bool?

        public init(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil) {
            self.perPage = perPage
            self.page = page
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts4.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var permissions: [Auth0.PermissionRequestPayload]

        public init(permissions: [Auth0.PermissionRequestPayload]) {
            self.permissions = permissions
        }
    }
}

extension Auth0Contracts4.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var permissions: [Auth0.PermissionRequestPayload]

        public init(permissions: [Auth0.PermissionRequestPayload]) {
            self.permissions = permissions
        }
    }
}
