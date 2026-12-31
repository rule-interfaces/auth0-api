public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts3.Hooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Auth0.Failure) -> [String: String]
            func create(id: String, _ request: [String: String]) async throws(Auth0.Failure)
            func update(id: String, _ request: [String: String]) async throws(Auth0.Failure)
            func delete(id: String, _ request: [String]) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Hooks.Secrets: HTTP.Interface {}

extension Auth0Contracts3.Hooks.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/hooks"
        \.id
        "secrets"
    }
}

extension Auth0Contracts3.Hooks.Secrets.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hooks"
        \.id
        "secrets"
        HTTP.Body.json([String: String].self)
    }
}

extension Auth0Contracts3.Hooks.Secrets.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/hooks"
        \.id
        "secrets"
        HTTP.Body.json([String: String].self)
    }
}

extension Auth0Contracts3.Hooks.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/hooks"
        \.id
        "secrets"
        HTTP.Body.json([String].self)
    }
}
