public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections.ScimConfiguration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Auth0.Failure) -> [Auth0.ScimTokenItem]
            func create(id: String, _ request: Auth0Contracts1.Connections.ScimConfiguration.Tokens.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateScimTokenResponseContent
            func delete(id: String, tokenId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Tokens: HTTP.Interface {}

extension Auth0Contracts1.Connections.ScimConfiguration.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "scim-configuration/tokens"
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "scim-configuration/tokens"
        HTTP.Body.json(Auth0Contracts1.Connections.ScimConfiguration.Tokens.Request.Create.self)
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Tokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connections"
        \.id
        "scim-configuration/tokens"
        \.tokenId
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Tokens {
    public enum Request {}
}

extension Auth0Contracts1.Connections.ScimConfiguration.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?
        public var tokenLifetime: Int64?

        public init(scopes: [String]? = nil, tokenLifetime: Int64? = nil) {
            self.scopes = scopes
            self.tokenLifetime = tokenLifetime
        }
    }
}
