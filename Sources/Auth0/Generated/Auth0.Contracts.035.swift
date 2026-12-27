public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.Branding.Phone {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding.Phone {
    public var templates: Auth0.Path.Branding.Phone.Templates { .init(contract: contract) }
}

extension Auth0.Path.Branding.Phone.Templates {
    public func list(disabled: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListPhoneTemplatesResponseContent {
        try await self.contract.branding.phone.templates.list(Auth0Contracts1.Branding.Phone.Templates.Request.ListQuery(disabled: disabled))
    }

    public func create(
        type: Auth0Contracts1.Branding.Phone.Templates.Request.Create.TypeValue? = nil,
        disabled: Bool? = nil,
        content: Auth0.PhoneTemplateContent? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreatePhoneTemplateResponseContent {
        try await self.contract.branding.phone.templates.create(Auth0Contracts1.Branding.Phone.Templates.Request.Create(type: type, disabled: disabled, content: content))
    }
}
