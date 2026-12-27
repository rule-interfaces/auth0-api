import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Reply

extension Auth0.Path.Branding.Templates {
    public struct UniversalLogin: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding.Templates {
    public var universalLogin: Auth0.Path.Branding.Templates.UniversalLogin { .init(contract: contract) }
}

extension Auth0.Path.Branding.Templates.UniversalLogin {
    public func get() async throws(Auth0.Failure) -> Auth0.GetUniversalLoginTemplateResponseContent { try await self.contract.branding.templates.universalLogin.get() }

    public func replace(_ request: Auth0.UpdateUniversalLoginTemplateRequestContent) async throws(Auth0.Failure) { _ = try await self.contract.branding.templates.universalLogin.replace(request) }

    public func delete() async throws(Auth0.Failure) { try await self.contract.branding.templates.universalLogin.delete() }

    public func replaceReply(_ request: Auth0.UpdateUniversalLoginTemplateRequestContent) async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.branding.templates.universalLogin.replace(request)
    }
}
