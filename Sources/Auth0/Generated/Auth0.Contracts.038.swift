public import Auth0_Types

extension Auth0.Path.Branding {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding {
    public var templates: Auth0.Path.Branding.Templates { .init(contract: contract) }
}
