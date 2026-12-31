public import Auth0_Contracts_1
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0.Path.Branding.Phone.Templates {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Branding.Phone.Templates {
    public func callAsFunction(_ id: String) -> Auth0.Path.Branding.Phone.Templates.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Branding.Phone.Templates.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetPhoneTemplateResponseContent { try await self.contract.branding.phone.templates.get(id: self.id) }

    public func update(content: Auth0.PartialPhoneTemplateContent? = nil, disabled: Bool? = nil) async throws(Auth0.Failure) -> Auth0.UpdatePhoneTemplateResponseContent {
        try await self.contract.branding.phone.templates.update(id: self.id, Auth0Contracts1.Branding.Phone.Templates.Request.Update(content: content, disabled: disabled))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.branding.phone.templates.delete(id: self.id) }

    public func `try`(
        to: String,
        deliveryMethod: Auth0Contracts1.Branding.Phone.Templates.Request.Try.DeliveryMethod? = nil,
        additional: [String: JSON] = [:],
        auth0CustomDomain: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreatePhoneTemplateTestNotificationResponseContent {
        try await self.contract.branding.phone.templates.`try`(
            id: self.id,
            Auth0Contracts1.Branding.Phone.Templates.Request.TryHeaders(auth0CustomDomain: auth0CustomDomain),
            Auth0Contracts1.Branding.Phone.Templates.Request.Try(to: to, deliveryMethod: deliveryMethod, additional: additional)
        )
    }
}
