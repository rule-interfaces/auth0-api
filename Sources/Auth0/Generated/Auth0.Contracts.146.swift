public import Auth0_Types

extension Auth0.Path {
    public struct Jobs: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var jobs: Auth0.Path.Jobs { .init(contract: contract) }
}
