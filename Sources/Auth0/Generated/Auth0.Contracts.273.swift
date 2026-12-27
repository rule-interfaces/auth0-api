public import Auth0_Types

extension Auth0.Path {
    public struct Client: Sendable {
        package let contract: Auth0Contracts.API
        package let clientId: String
    }
}

extension Auth0.Path {
    public func client(_ clientId: String) -> Auth0.Path.Client { .init(contract: contract, clientId: clientId) }
}
