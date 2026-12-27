public import Auth0_Types

extension Auth0.Path.Guardian.Factors {
    public struct Email: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors {
    public var email: Auth0.Path.Guardian.Factors.Email { .init(contract: contract) }
}
