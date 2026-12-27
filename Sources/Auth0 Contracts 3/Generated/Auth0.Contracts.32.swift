public import Auth0_Types
public import Auth0_Types_6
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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var effectiveRoles: Auth0Contracts3.Organizations.Members.EffectiveRoles { get }
            var roles: Auth0Contracts3.Organizations.Members.Roles { get }
            func list(id: String, _ query: Auth0Contracts3.Organizations.Members.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationMembersResponseContent
            func create(id: String, _ request: Auth0Contracts3.Organizations.Members.Request.Create) async throws(Auth0.Failure)
            func delete(id: String, _ request: Auth0Contracts3.Organizations.Members.Request.Delete) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.Members: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "members"
        HTTP.Query.form(Auth0Contracts3.Organizations.Members.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Members.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "members"
        HTTP.Body.json(Auth0Contracts3.Organizations.Members.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "members"
        HTTP.Body.json(Auth0Contracts3.Organizations.Members.Request.Delete.self)
    }
}

extension Auth0Contracts3.Organizations.Members {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?
        public var fields: String?
        public var includeFields: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil, fields: String? = nil, includeFields: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts3.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var members: [String]
        @Rest
        public var additional: [String: JSON]

        public init(members: [String], additional: [String: JSON] = [:]) {
            self.members = members
            self.additional = additional
        }
    }
}

extension Auth0Contracts3.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var members: [String]
        @Rest
        public var additional: [String: JSON]

        public init(members: [String], additional: [String: JSON] = [:]) {
            self.members = members
            self.additional = additional
        }
    }
}
