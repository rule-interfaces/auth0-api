public import Auth0_Types

extension Auth0.Path {
    public struct Flow: Sendable {
        package let contract: Auth0Contracts.API
        package let flowId: String
    }
}

extension Auth0.Path {
    public func flow(_ flowId: String) -> Auth0.Path.Flow { .init(contract: contract, flowId: flowId) }
}
