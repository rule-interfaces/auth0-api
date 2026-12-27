public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path {
    public struct EmailTemplatesStep: Sendable {
        package let contract: Auth0Contracts.API
        package let templateName: String
    }
}

extension Auth0.Path {
    public func emailTemplates(_ templateName: String) -> Auth0.Path.EmailTemplatesStep { .init(contract: contract, templateName: templateName) }
}

extension Auth0.Path.EmailTemplatesStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetEmailTemplateResponseContent { try await self.contract.emailTemplates.get(templateName: self.templateName) }

    public func replace(
        template: Auth0Contracts2.EmailTemplates.Request.Replace.Template,
        body: String? = nil,
        from: String? = nil,
        resultUrl: String? = nil,
        subject: String? = nil,
        syntax: String? = nil,
        urlLifetimeInSeconds: Double? = nil,
        includeEmailInRedirect: Bool? = nil,
        enabled: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.SetEmailTemplateResponseContent {
        try await self.contract.emailTemplates.replace(
            templateName: self.templateName,
            Auth0Contracts2.EmailTemplates.Request.Replace(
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

    public func update(
        template: Auth0Contracts2.EmailTemplates.Request.Update.Template? = nil,
        body: String? = nil,
        from: String? = nil,
        resultUrl: String? = nil,
        subject: String? = nil,
        syntax: String? = nil,
        urlLifetimeInSeconds: Double? = nil,
        includeEmailInRedirect: Bool? = nil,
        enabled: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateEmailTemplateResponseContent {
        try await self.contract.emailTemplates.update(
            templateName: self.templateName,
            Auth0Contracts2.EmailTemplates.Request.Update(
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
