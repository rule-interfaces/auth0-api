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
import JSON

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var members: Auth0Contracts2.Groups.Members { get }
            var roles: Auth0Contracts2.Groups.Roles { get }
            func list(_ query: Auth0Contracts2.Groups.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListGroupsResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetGroupResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Groups: HTTP.Interface {}

extension Auth0Contracts2.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/groups"
        HTTP.Query.form(Auth0Contracts2.Groups.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/groups"
        \.id
    }
}

extension Auth0Contracts2.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/groups"
        \.id
    }
}

extension Auth0Contracts2.Groups {
    public enum Request {}
}

extension Auth0Contracts2.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var connectionId: String?
        public var name: String?
        public var externalId: String?
        public var search: String?
        public var fields: String?
        public var includeFields: Bool?
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?

        public init(
            connectionId: String? = nil,
            name: String? = nil,
            externalId: String? = nil,
            search: String? = nil,
            fields: String? = nil,
            includeFields: Bool? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeTotals: Bool? = nil,
            from: String? = nil,
            take: Int64? = nil
        ) {
            self.connectionId = connectionId
            self.name = name
            self.externalId = externalId
            self.search = search
            self.fields = fields
            self.includeFields = includeFields
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
        }
    }
}
