public import Auth0_Types

extension Auth0.Path {
    public struct Stats: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var stats: Auth0.Path.Stats { .init(contract: contract) }
}
