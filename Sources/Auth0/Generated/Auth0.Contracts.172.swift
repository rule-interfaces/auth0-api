public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Organizations {
    public struct Search: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Organizations {
    public var search: Auth0.Path.Organizations.Search { .init(contract: contract) }
}

extension Auth0.Path.Organizations.Search {
    public func get(
        q: String? = nil,
        parser: Auth0Contracts3.Organizations.Search.Request.GetQuery.Parser? = nil,
        take: Int64? = nil,
        from: String? = nil,
        sort: Auth0Contracts3.Organizations.Search.Request.GetQuery.Sort? = nil
    ) async throws(Auth0.Failure) -> Auth0.SearchOrganizationsPaginatedResponseContent {
        try await self.contract.organizations.search.get(Auth0Contracts3.Organizations.Search.Request.GetQuery(q: q, parser: parser, take: take, from: from, sort: sort))
    }
}
