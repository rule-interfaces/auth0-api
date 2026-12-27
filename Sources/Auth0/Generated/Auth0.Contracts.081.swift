public import Auth0_Types

extension Auth0.Path {
    public struct Emails: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var emails: Auth0.Path.Emails { .init(contract: contract) }
}
