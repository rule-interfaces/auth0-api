import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5

extension Auth0.Path.Organizations.Item {
    public struct ClientGrants: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var clientGrants: Auth0.Path.Organizations.Item.ClientGrants { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.ClientGrants {
    public func list(
        audience: String? = nil,
        clientId: String? = nil,
        grantIds: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListOrganizationClientGrantsResponseContent {
        try await self.contract.organizations.clientGrants.list(
            id: self.id,
            Auth0Contracts3.Organizations.ClientGrants.Request.ListQuery(audience: audience, clientId: clientId, grantIds: grantIds, page: page, perPage: perPage, includeTotals: includeTotals)
        )
    }

    public func create(grantId: String) async throws(Auth0.Failure) -> Auth0.AssociateOrganizationClientGrantResponseContent {
        try await self.contract.organizations.clientGrants.create(id: self.id, Auth0Contracts3.Organizations.ClientGrants.Request.Create(grantId: grantId))
    }
}
