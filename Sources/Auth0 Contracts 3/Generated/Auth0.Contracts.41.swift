public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts3.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Partials: Partials.Interface, Sendable {
        public protocol Interface {
            func get(prompt: String) async throws(Auth0.Failure) -> JSON
            func replace(prompt: String, _ request: JSON) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Prompts.Partials: HTTP.Interface {}

extension Auth0Contracts3.Prompts.Partials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/prompts"
        \.prompt
        "partials"
    }
}

extension Auth0Contracts3.Prompts.Partials.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/prompts"
        \.prompt
        "partials"
        HTTP.Body.json(JSON.self)
    }
}
