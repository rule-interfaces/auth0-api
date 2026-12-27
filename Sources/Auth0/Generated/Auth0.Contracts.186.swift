public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item {
    public struct ConnectionsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let connectionId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func connections(_ connectionId: String) -> Auth0.Path.Organizations.Item.ConnectionsStep { .init(contract: contract, id: id, connectionId: connectionId) }
}

extension Auth0.Path.Organizations.Item.ConnectionsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationAllConnectionResponseContent {
        try await self.contract.organizations.connections.get(id: self.id, connectionId: self.connectionId)
    }

    public func update(
        organizationConnectionName: String? = nil,
        assignMembershipOnLogin: Bool? = nil,
        showAsButton: Bool? = nil,
        isSignupEnabled: Bool? = nil,
        organizationAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationAccessLevel? = nil,
        organizationMemberAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationMemberAccessLevel? = nil,
        isEnabled: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationAllConnectionResponseContent {
        try await self.contract.organizations.connections.update(
            id: self.id,
            connectionId: self.connectionId,
            Auth0Contracts3.Organizations.Connections.Request.Update(
                organizationConnectionName: organizationConnectionName,
                assignMembershipOnLogin: assignMembershipOnLogin,
                showAsButton: showAsButton,
                isSignupEnabled: isSignupEnabled,
                organizationAccessLevel: organizationAccessLevel,
                organizationMemberAccessLevel: organizationMemberAccessLevel,
                isEnabled: isEnabled
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.organizations.connections.delete(id: self.id, connectionId: self.connectionId) }
}
