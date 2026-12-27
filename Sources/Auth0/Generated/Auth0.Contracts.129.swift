public import Auth0_Types

extension Auth0.Path.Guardian.Factors.PushNotification {
    public struct Providers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.PushNotification {
    public var providers: Auth0.Path.Guardian.Factors.PushNotification.Providers { .init(contract: contract) }
}
