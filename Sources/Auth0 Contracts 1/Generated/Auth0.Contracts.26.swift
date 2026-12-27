public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.Branding.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UniversalLogin: UniversalLogin.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetUniversalLoginTemplateResponseContent
            func replace(_ request: Auth0.UpdateUniversalLoginTemplateRequestContent) async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete() async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Branding.Templates.UniversalLogin: HTTP.Interface {}

extension Auth0Contracts1.Branding.Templates.UniversalLogin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/branding/templates/universal-login"
    }
}

extension Auth0Contracts1.Branding.Templates.UniversalLogin.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/branding/templates/universal-login"
        HTTP.Body.json(Auth0.UpdateUniversalLoginTemplateRequestContent.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Auth0.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Auth0.Failure.refusal)
    }
}

extension Auth0Contracts1.Branding.Templates.UniversalLogin.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/branding/templates/universal-login"
    }
}
