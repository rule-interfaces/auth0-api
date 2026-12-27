import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path {
    public struct ConnectionsDirectoryProvisionings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var connectionsDirectoryProvisionings: Auth0.Path.ConnectionsDirectoryProvisionings { .init(contract: contract) }
}

extension Auth0.Path.ConnectionsDirectoryProvisionings {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListDirectoryProvisioningsResponseContent {
        try await self.contract.connectionsDirectoryProvisionings.list(Auth0Contracts2.ConnectionsDirectoryProvisionings.Request.ListQuery(from: from, take: take))
    }
}
