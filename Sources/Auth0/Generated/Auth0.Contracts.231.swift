public import Auth0_Types

extension Auth0.Path {
    public struct Tickets: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var tickets: Auth0.Path.Tickets { .init(contract: contract) }
}
