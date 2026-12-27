public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path {
    public struct EmailTemplates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var emailTemplates: Auth0.Path.EmailTemplates { .init(contract: contract) }
}

extension Auth0.Path.EmailTemplates {
    public func create(
        template: Auth0Contracts2.EmailTemplates.Request.Create.Template,
        body: String? = nil,
        from: String? = nil,
        resultUrl: String? = nil,
        subject: String? = nil,
        syntax: String? = nil,
        urlLifetimeInSeconds: Double? = nil,
        includeEmailInRedirect: Bool? = nil,
        enabled: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateEmailTemplateResponseContent {
        try await self.contract.emailTemplates.create(
            Auth0Contracts2.EmailTemplates.Request.Create(
                template: template,
                body: body,
                from: from,
                resultUrl: resultUrl,
                subject: subject,
                syntax: syntax,
                urlLifetimeInSeconds: urlLifetimeInSeconds,
                includeEmailInRedirect: includeEmailInRedirect,
                enabled: enabled
            )
        )
    }
}
