public import Auth0_Types

extension Auth0.Path.Guardian.Factors.Sms {
    public struct Providers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Sms {
    public var providers: Auth0.Path.Guardian.Factors.Sms.Providers { .init(contract: contract) }
}
