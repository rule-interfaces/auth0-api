public import Auth0_Types

extension Auth0.Path.Guardian.Factors {
    public struct Phone: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors {
    public var phone: Auth0.Path.Guardian.Factors.Phone { .init(contract: contract) }
}
