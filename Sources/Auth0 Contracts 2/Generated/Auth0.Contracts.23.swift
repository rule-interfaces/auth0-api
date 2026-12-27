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

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.Grants.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUserGrantsResponseContent
            func delete(_ query: Auth0Contracts2.Grants.Request.DeleteQuery) async throws(Auth0.Failure)
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Grants: HTTP.Interface {}

extension Auth0Contracts2.Grants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/grants"
        HTTP.Query.form(Auth0Contracts2.Grants.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Grants.DeleteQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/grants"
        HTTP.Query.form(Auth0Contracts2.Grants.Request.DeleteQuery.self)
    }
}

extension Auth0Contracts2.Grants.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/grants"
        \.id
    }
}

extension Auth0Contracts2.Grants {
    public enum Request {}
}

extension Auth0Contracts2.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includeTotals: Bool?
        public var userId: String?
        public var clientId: String?
        public var audience: String?

        public init(perPage: Int64? = nil, page: Int64? = nil, includeTotals: Bool? = nil, userId: String? = nil, clientId: String? = nil, audience: String? = nil) {
            self.perPage = perPage
            self.page = page
            self.includeTotals = includeTotals
            self.userId = userId
            self.clientId = clientId
            self.audience = audience
        }
    }
}

extension Auth0Contracts2.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}
