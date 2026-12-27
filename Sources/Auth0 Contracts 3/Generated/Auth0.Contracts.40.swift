public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts3.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomText: CustomText.Interface, Sendable {
        public protocol Interface {
            func get(prompt: String, language: String) async throws(Auth0.Failure) -> JSON
            func replace(prompt: String, language: String, _ request: JSON) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Prompts.CustomText: HTTP.Interface {}

extension Auth0Contracts3.Prompts.CustomText.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/prompts"
        \.prompt
        "custom-text"
        \.language
    }
}

extension Auth0Contracts3.Prompts.CustomText.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/prompts"
        \.prompt
        "custom-text"
        \.language
        HTTP.Body.json(JSON.self)
    }
}
