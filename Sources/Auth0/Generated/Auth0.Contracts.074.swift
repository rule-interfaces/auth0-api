import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path {
    public struct ConnectionsScimConfigurations: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var connectionsScimConfigurations: Auth0.Path.ConnectionsScimConfigurations { .init(contract: contract) }
}

extension Auth0.Path.ConnectionsScimConfigurations {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListSCIMConfigurationsResponseContent {
        try await self.contract.connectionsScimConfigurations.list(Auth0Contracts2.ConnectionsScimConfigurations.Request.ListQuery(from: from, take: take))
    }
}
