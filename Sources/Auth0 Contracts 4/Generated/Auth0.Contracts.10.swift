public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts4.SelfServiceProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomText: CustomText.Interface, Sendable {
        public protocol Interface {
            func list(id: String, language: String, page: String) async throws(Auth0.Failure) -> [String: String]
            func replace(id: String, language: String, page: String, _ request: [String: String]) async throws(Auth0.Failure) -> [String: String]
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.CustomText: HTTP.Interface {}

extension Auth0Contracts4.SelfServiceProfiles.CustomText.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/self-service-profiles"
        \.id
        "custom-text"
        \.language
        \.page
    }
}

extension Auth0Contracts4.SelfServiceProfiles.CustomText.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/self-service-profiles"
        \.id
        "custom-text"
        \.language
        \.page
        HTTP.Body.json([String: String].self)
    }
}
