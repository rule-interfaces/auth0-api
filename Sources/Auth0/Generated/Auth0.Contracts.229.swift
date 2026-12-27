public import Auth0_Types

extension Auth0.Path {
    public struct Tenants: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var tenants: Auth0.Path.Tenants { .init(contract: contract) }
}
