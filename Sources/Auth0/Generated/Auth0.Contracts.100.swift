public import Auth0_Types

extension Auth0.Path.Flows {
    public struct Vault: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Flows {
    public var vault: Auth0.Path.Flows.Vault { .init(contract: contract) }
}
