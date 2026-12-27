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
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: Auth0Contracts4.Users.Sessions.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUserSessionsPaginatedResponseContent
            func delete(userId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users.Sessions: HTTP.Interface {}

extension Auth0Contracts4.Users.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.userId
        "sessions"
        HTTP.Query.form(Auth0Contracts4.Users.Sessions.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.userId
        "sessions"
    }
}

extension Auth0Contracts4.Users.Sessions {
    public enum Request {}
}

extension Auth0Contracts4.Users.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?

        public init(includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) {
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
        }
    }
}
