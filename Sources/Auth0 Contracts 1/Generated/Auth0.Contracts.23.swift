public import Auth0_Types
public import Auth0_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts1.Branding.Phone.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(id: String, _ request: JSON) async throws(Auth0.Failure) -> Auth0.ResetPhoneTemplateResponseContent
        }
    }
}

extension Auth0Contracts1.Branding.Phone.Templates.Reset: HTTP.Interface {}

extension Auth0Contracts1.Branding.Phone.Templates.Reset.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/branding/phone/templates"
        \.id
        "reset"
        HTTP.Body.json(JSON.self)
    }
}
