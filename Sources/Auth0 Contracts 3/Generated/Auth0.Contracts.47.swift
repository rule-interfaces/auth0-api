public import Auth0_Types
public import Auth0_Types_4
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

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RefreshTokens: RefreshTokens.Interface, Sendable {
        public protocol Interface {
            var revoke: Auth0Contracts3.RefreshTokens.Revoke { get }
            func list(_ query: Auth0Contracts3.RefreshTokens.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.GetRefreshTokensPaginatedResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetRefreshTokenResponseContent
            func update(id: String, _ request: Auth0Contracts3.RefreshTokens.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateRefreshTokenResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.RefreshTokens: HTTP.Interface {}

extension Auth0Contracts3.RefreshTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/refresh-tokens"
        HTTP.Query.form(Auth0Contracts3.RefreshTokens.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.RefreshTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/refresh-tokens"
        \.id
    }
}

extension Auth0Contracts3.RefreshTokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/refresh-tokens"
        \.id
        HTTP.Body.json(Auth0Contracts3.RefreshTokens.Request.Update.self)
    }
}

extension Auth0Contracts3.RefreshTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/refresh-tokens"
        \.id
    }
}

extension Auth0Contracts3.RefreshTokens {
    public enum Request {}
}

extension Auth0Contracts3.RefreshTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var userId: String
        public var clientId: String?
        public var from: String?
        public var take: Int64?
        public var fields: String?
        public var includeFields: Bool?

        public init(userId: String, clientId: String? = nil, from: String? = nil, take: Int64? = nil, fields: String? = nil, includeFields: Bool? = nil) {
            self.userId = userId
            self.clientId = clientId
            self.from = from
            self.take = take
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts3.RefreshTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var refreshTokenMetadata: JSON?

        public init(refreshTokenMetadata: JSON? = nil) {
            self.refreshTokenMetadata = refreshTokenMetadata
        }
    }
}
