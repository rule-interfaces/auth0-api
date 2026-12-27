import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.ClientGrants.Item {
    public struct Organizations: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.ClientGrants.Item {
    public var organizations: Auth0.Path.ClientGrants.Item.Organizations { .init(contract: contract, id: id) }
}

extension Auth0.Path.ClientGrants.Item.Organizations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListClientGrantOrganizationsResponseContent {
        try await self.contract.clientGrants.organizations.list(
            id: self.id,
            Auth0Contracts1.ClientGrants.Organizations.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, from: from, take: take)
        )
    }
}
