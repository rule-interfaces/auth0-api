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
import JSON

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts4.Users.Logs.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.UserListLogResponseContent
        }
    }
}

extension Auth0Contracts4.Users.Logs: HTTP.Interface {}

extension Auth0Contracts4.Users.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "logs"
        HTTP.Query.form(Auth0Contracts4.Users.Logs.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.Logs {
    public enum Request {}
}

extension Auth0Contracts4.Users.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var sort: String?
        public var includeTotals: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, sort: String? = nil, includeTotals: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.sort = sort
            self.includeTotals = includeTotals
        }
    }
}
