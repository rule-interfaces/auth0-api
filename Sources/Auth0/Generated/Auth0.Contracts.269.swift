public import Auth0_Types

extension Auth0.Path {
    public struct VerifiableCredentials: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var verifiableCredentials: Auth0.Path.VerifiableCredentials { .init(contract: contract) }
}
