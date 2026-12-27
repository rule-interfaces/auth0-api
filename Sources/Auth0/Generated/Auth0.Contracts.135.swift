public import Auth0_Types

extension Auth0.Path.Guardian.Factors {
    public struct Sms: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors {
    public var sms: Auth0.Path.Guardian.Factors.Sms { .init(contract: contract) }
}
