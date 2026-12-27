public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_6

extension Auth0.Path.Organizations.Item {
    public struct Connections: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var connections: Auth0.Path.Organizations.Item.Connections { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.Connections {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, isEnabled: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationAllConnectionsResponseContent {
        try await self.contract.organizations.connections.list(
            id: self.id,
            Auth0Contracts3.Organizations.Connections.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, isEnabled: isEnabled)
        )
    }

    public func create(
        connectionId: String,
        organizationConnectionName: String? = nil,
        assignMembershipOnLogin: Bool? = nil,
        showAsButton: Bool? = nil,
        isSignupEnabled: Bool? = nil,
        organizationAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationAccessLevel? = nil,
        organizationMemberAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationMemberAccessLevel? = nil,
        isEnabled: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateOrganizationAllConnectionResponseContent {
        try await self.contract.organizations.connections.create(
            id: self.id,
            Auth0Contracts3.Organizations.Connections.Request.Create(
                connectionId: connectionId,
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
}
