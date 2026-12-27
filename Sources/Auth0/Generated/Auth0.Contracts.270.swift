public import Auth0_Types

extension Auth0.Path.VerifiableCredentials {
    public struct Verification: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.VerifiableCredentials {
    public var verification: Auth0.Path.VerifiableCredentials.Verification { .init(contract: contract) }
}
