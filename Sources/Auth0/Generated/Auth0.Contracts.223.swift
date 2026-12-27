public import Auth0_Types

extension Auth0.Path {
    public struct Sessions: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var sessions: Auth0.Path.Sessions { .init(contract: contract) }
}
