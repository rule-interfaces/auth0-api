public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_6

extension Auth0.Path.Organizations.Item {
    public struct Invitations: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var invitations: Auth0.Path.Organizations.Item.Invitations { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.Invitations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        sort: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListOrganizationInvitationsResponseContent {
        try await self.contract.organizations.invitations.list(
            id: self.id,
            Auth0Contracts3.Organizations.Invitations.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, fields: fields, includeFields: includeFields, sort: sort)
        )
    }

    public func create(
        _ headers: Auth0Contracts3.Organizations.Invitations.Request.CreateHeaders,
        _ request: Auth0Contracts3.Organizations.Invitations.Request.Create
    ) async throws(Auth0.Failure) -> Auth0.CreateOrganizationInvitationResponseContent {
        try await self.contract.organizations.invitations.create(id: self.id, headers, request)
    }
}
