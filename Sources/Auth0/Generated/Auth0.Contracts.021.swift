public import Auth0_Types

extension Auth0.Path.Anomaly.Blocks {
    public struct Ips: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Anomaly.Blocks {
    public var ips: Auth0.Path.Anomaly.Blocks.Ips { .init(contract: contract) }
}
