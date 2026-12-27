import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0.Path {
    public struct Agents: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var agents: Auth0.Path.Agents { .init(contract: contract) }
}

extension Auth0.Path.Agents {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListAgentsResponseContent {
        try await self.contract.agents.list(Auth0Contracts1.Agents.Request.ListQuery(from: from, take: take))
    }

    public func create(name: String, clientId: String? = nil, externalAgentId: String? = nil, metadata: JSON? = nil) async throws(Auth0.Failure) -> Auth0.AgentResponseContent {
        try await self.contract.agents.create(Auth0Contracts1.Agents.Request.Create(name: name, clientId: clientId, externalAgentId: externalAgentId, metadata: metadata))
    }
}
