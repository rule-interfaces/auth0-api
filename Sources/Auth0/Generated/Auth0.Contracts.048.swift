public import Auth0_Types

extension Auth0.Path.Clients {
    public struct Cimd: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Clients {
    public var cimd: Auth0.Path.Clients.Cimd { .init(contract: contract) }
}
