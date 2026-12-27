public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_4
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

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var groups: Auth0Contracts4.Roles.Groups { get }
            var permissions: Auth0Contracts4.Roles.Permissions { get }
            var users: Auth0Contracts4.Roles.Users { get }
            func list(_ query: Auth0Contracts4.Roles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListRolesResponseContent
            func create(_ request: Auth0Contracts4.Roles.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateRoleResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetRoleResponseContent
            func update(id: String, _ request: Auth0Contracts4.Roles.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateRoleResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Roles: HTTP.Interface {}

extension Auth0Contracts4.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        HTTP.Query.form(Auth0Contracts4.Roles.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        HTTP.Body.json(Auth0Contracts4.Roles.Request.Create.self)
    }
}

extension Auth0Contracts4.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        \.id
    }
}

extension Auth0Contracts4.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/roles"
        \.id
        HTTP.Body.json(Auth0Contracts4.Roles.Request.Update.self)
    }
}

extension Auth0Contracts4.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/roles"
        \.id
    }
}

extension Auth0Contracts4.Roles {
    public enum Request {}
}

extension Auth0Contracts4.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includeTotals: Bool?
        public var nameFilter: String?
        public var type: Auth0Contracts4.Roles.Request.ListQuery.TypeValue?
        public var ownerId: String?
        public var from: String?
        public var take: Int64?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            includeTotals: Bool? = nil,
            nameFilter: String? = nil,
            type: Auth0Contracts4.Roles.Request.ListQuery.TypeValue? = nil,
            ownerId: String? = nil,
            from: String? = nil,
            take: Int64? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.includeTotals = includeTotals
            self.nameFilter = nameFilter
            self.type = type
            self.ownerId = ownerId
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts4.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var type: Auth0Contracts4.Roles.Request.Create.TypeValue?
        public var ownerId: String?

        public init(name: String, description: String? = nil, type: Auth0Contracts4.Roles.Request.Create.TypeValue? = nil, ownerId: String? = nil) {
            self.name = name
            self.description = description
            self.type = type
            self.ownerId = ownerId
        }
    }
}

extension Auth0Contracts4.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?

        public init(name: String? = nil, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension Auth0Contracts4.Roles.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension Auth0Contracts4.Roles.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tenant
        case organization
    }
}

extension Auth0Contracts4.Roles.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tenant": .tenant
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tenant: "tenant"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts4.Roles.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tenant
        case organization
        case other(String)
    }
}
