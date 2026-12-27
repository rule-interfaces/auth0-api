public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.RefreshTokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: Auth0Contracts3.RefreshTokens.Revoke.RequestValues.CallAsFunction) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.RefreshTokens.Revoke: HTTP.Interface {}

extension Auth0Contracts3.RefreshTokens.Revoke.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/refresh-tokens/revoke"
        HTTP.Body.json(Auth0Contracts3.RefreshTokens.Revoke.RequestValues.CallAsFunction.self)
    }
}

extension Auth0Contracts3.RefreshTokens.Revoke {
    public enum RequestValues {}
}

extension Auth0Contracts3.RefreshTokens.Revoke.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?
        public var userId: String?
        public var clientId: String?
        public var audience: String?

        public init(ids: [String]? = nil, userId: String? = nil, clientId: String? = nil, audience: String? = nil) {
            self.ids = ids
            self.userId = userId
            self.clientId = clientId
            self.audience = audience
        }
    }
}
