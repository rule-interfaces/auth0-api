public import Auth0_Types

extension Auth0.Path {
    public struct Experimentation: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var experimentation: Auth0.Path.Experimentation { .init(contract: contract) }
}
