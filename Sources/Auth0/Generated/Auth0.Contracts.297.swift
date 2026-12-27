public import Auth0_Types

extension Auth0.Path {
    public struct User: Sendable {
        package let contract: Auth0Contracts.API
        package let userId: String
    }
}

extension Auth0.Path {
    public func user(_ userId: String) -> Auth0.Path.User { .init(contract: contract, userId: userId) }
}
