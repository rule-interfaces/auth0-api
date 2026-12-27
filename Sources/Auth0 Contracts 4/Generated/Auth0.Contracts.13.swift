public import Auth0_Types
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetSessionResponseContent
            func update(id: String, _ request: Auth0Contracts4.Sessions.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateSessionResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func revoke(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Sessions: HTTP.Interface {}

extension Auth0Contracts4.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sessions"
        \.id
    }
}

extension Auth0Contracts4.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sessions"
        \.id
        HTTP.Body.json(Auth0Contracts4.Sessions.Request.Update.self)
    }
}

extension Auth0Contracts4.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sessions"
        \.id
    }
}

extension Auth0Contracts4.Sessions.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sessions"
        \.id
        "revoke"
    }
}

extension Auth0Contracts4.Sessions {
    public enum Request {}
}

extension Auth0Contracts4.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var sessionMetadata: JSON?

        public init(sessionMetadata: JSON? = nil) {
            self.sessionMetadata = sessionMetadata
        }
    }
}
