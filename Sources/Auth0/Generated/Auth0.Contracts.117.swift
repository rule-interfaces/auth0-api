public import Auth0_Types

extension Auth0.Path.Guardian.Factors {
    public struct Duo: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors {
    public var duo: Auth0.Path.Guardian.Factors.Duo { .init(contract: contract) }
}
