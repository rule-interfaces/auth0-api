import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item {
    public struct EnabledConnectionsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let connectionId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func enabledConnections(_ connectionId: String) -> Auth0.Path.Organizations.Item.EnabledConnectionsStep { .init(contract: contract, id: id, connectionId: connectionId) }
}

extension Auth0.Path.Organizations.Item.EnabledConnectionsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationConnectionResponseContent {
        try await self.contract.organizations.enabledConnections.get(id: self.id, connectionId: self.connectionId)
    }

    public func update(assignMembershipOnLogin: Bool? = nil, isSignupEnabled: Bool? = nil, showAsButton: Bool? = nil) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationConnectionResponseContent {
        try await self.contract.organizations.enabledConnections.update(
            id: self.id,
            connectionId: self.connectionId,
            Auth0Contracts3.Organizations.EnabledConnections.Request.Update(assignMembershipOnLogin: assignMembershipOnLogin, isSignupEnabled: isSignupEnabled, showAsButton: showAsButton)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.organizations.enabledConnections.delete(id: self.id, connectionId: self.connectionId) }
}
