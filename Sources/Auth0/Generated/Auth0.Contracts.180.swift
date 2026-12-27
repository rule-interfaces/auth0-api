import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_6

extension Auth0.Path.Organizations.Item {
    public struct EnabledConnections: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var enabledConnections: Auth0.Path.Organizations.Item.EnabledConnections { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.EnabledConnections {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationConnectionsResponseContent {
        try await self.contract.organizations.enabledConnections.list(
            id: self.id,
            Auth0Contracts3.Organizations.EnabledConnections.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals)
        )
    }

    public func create(
        connectionId: String,
        assignMembershipOnLogin: Bool? = nil,
        isSignupEnabled: Bool? = nil,
        showAsButton: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.AddOrganizationConnectionResponseContent {
        try await self.contract.organizations.enabledConnections.create(
            id: self.id,
            Auth0Contracts3.Organizations.EnabledConnections.Request.Create(
                connectionId: connectionId,
                assignMembershipOnLogin: assignMembershipOnLogin,
                isSignupEnabled: isSignupEnabled,
                showAsButton: showAsButton
            )
        )
    }
}
