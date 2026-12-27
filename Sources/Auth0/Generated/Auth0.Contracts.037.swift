import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_5
public import JSON

extension Auth0.Path.Branding.Phone.Templates.Item {
    public struct Reset: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Branding.Phone.Templates.Item {
    public var reset: Auth0.Path.Branding.Phone.Templates.Item.Reset { .init(contract: contract, id: id) }
}

extension Auth0.Path.Branding.Phone.Templates.Item.Reset {
    public func callAsFunction(_ request: JSON) async throws(Auth0.Failure) -> Auth0.ResetPhoneTemplateResponseContent { try await self.contract.branding.phone.templates.reset(id: self.id, request) }
}
