import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.Stats {
    public struct ActiveUsers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Stats {
    public var activeUsers: Auth0.Path.Stats.ActiveUsers { .init(contract: contract) }
}

extension Auth0.Path.Stats.ActiveUsers {
    public func get() async throws(Auth0.Failure) -> Double { try await self.contract.stats.activeUsers.get() }
}
