public import Auth0_Types

extension Auth0.Path.Guardian.Factors {
    public struct PushNotification: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors {
    public var pushNotification: Auth0.Path.Guardian.Factors.PushNotification { .init(contract: contract) }
}
