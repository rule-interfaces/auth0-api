import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path.Stats {
    public struct Daily: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Stats {
    public var daily: Auth0.Path.Stats.Daily { .init(contract: contract) }
}

extension Auth0.Path.Stats.Daily {
    public func list(from: String? = nil, to: String? = nil) async throws(Auth0.Failure) -> [Auth0.DailyStats] {
        try await self.contract.stats.daily.list(Auth0Contracts4.Stats.Daily.Request.ListQuery(from: from, to: to))
    }
}
