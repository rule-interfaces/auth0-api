public import Auth0_Types

extension Auth0.Path {
    public struct Guardian: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var guardian: Auth0.Path.Guardian { .init(contract: contract) }
}
