public import Auth0_Types

extension Auth0.Path.Guardian.Factors.Phone {
    public struct Providers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Phone {
    public var providers: Auth0.Path.Guardian.Factors.Phone.Providers { .init(contract: contract) }
}
