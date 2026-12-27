public import Auth0_Types

extension Auth0.Path.Branding {
    public struct Phone: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Branding {
    public var phone: Auth0.Path.Branding.Phone { .init(contract: contract) }
}
