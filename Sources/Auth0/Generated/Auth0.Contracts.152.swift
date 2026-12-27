public import Auth0_Types

extension Auth0.Path {
    public struct Keys: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var keys: Auth0.Path.Keys { .init(contract: contract) }
}
