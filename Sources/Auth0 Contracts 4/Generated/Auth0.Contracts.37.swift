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
import JSON

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Auth0Contracts4.Users.Groups.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetUserGroupsResponseContent
        }
    }
}

extension Auth0Contracts4.Users.Groups: HTTP.Interface {}

extension Auth0Contracts4.Users.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "groups"
        HTTP.Query.form(Auth0Contracts4.Users.Groups.Request.GetQuery.self)
    }
}

extension Auth0Contracts4.Users.Groups {
    public enum Request {}
}

extension Auth0Contracts4.Users.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?

        public init(fields: String? = nil, includeFields: Bool? = nil, page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) {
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
