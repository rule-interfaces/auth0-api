import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Reply

extension Auth0.Path.Guardian.Factors.Sms {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Sms {
    public var templates: Auth0.Path.Guardian.Factors.Sms.Templates { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Sms.Templates {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorSmsTemplatesResponseContent { try await self.contract.guardian.factors.sms.templates.get().body }

    public func replace(enrollmentMessage: String, verificationMessage: String) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorSmsTemplatesResponseContent {
        try await self.contract.guardian.factors.sms.templates.replace(
            Auth0Contracts2.Guardian.Factors.Sms.Templates.Request.Replace(enrollmentMessage: enrollmentMessage, verificationMessage: verificationMessage)
        )
    }

    public func getReply() async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Auth0.GetGuardianFactorSmsTemplatesResponseContent> {
        try await self.contract.guardian.factors.sms.templates.get()
    }
}
