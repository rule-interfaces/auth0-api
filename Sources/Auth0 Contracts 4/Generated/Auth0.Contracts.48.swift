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
    public struct RefreshTokens: RefreshTokens.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: Auth0Contracts4.Users.RefreshTokens.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListRefreshTokensPaginatedResponseContent
            func delete(userId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users.RefreshTokens: HTTP.Interface {}

extension Auth0Contracts4.Users.RefreshTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.userId
        "refresh-tokens"
        HTTP.Query.form(Auth0Contracts4.Users.RefreshTokens.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.RefreshTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.userId
        "refresh-tokens"
    }
}

extension Auth0Contracts4.Users.RefreshTokens {
    public enum Request {}
}

extension Auth0Contracts4.Users.RefreshTokens.Request {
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
