public import Auth0_Types

extension Auth0.Path {
    public struct Anomaly: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var anomaly: Auth0.Path.Anomaly { .init(contract: contract) }
}

extension Auth0.Path.Anomaly {
    public struct Blocks: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Anomaly {
    public var blocks: Auth0.Path.Anomaly.Blocks { .init(contract: contract) }
}
