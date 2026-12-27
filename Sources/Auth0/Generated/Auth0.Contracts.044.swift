public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.ClientGrants {
    public struct Search: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.ClientGrants {
    public var search: Auth0.Path.ClientGrants.Search { .init(contract: contract) }
}

extension Auth0.Path.ClientGrants.Search {
    public func get(
        q: String? = nil,
        parser: Auth0Contracts1.ClientGrants.Search.Request.GetQuery.Parser? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        take: Int64? = nil,
        from: String? = nil,
        sort: Auth0Contracts1.ClientGrants.Search.Request.GetQuery.Sort? = nil
    ) async throws(Auth0.Failure) -> Auth0.SearchClientGrantsResponseContent {
        try await self.contract.clientGrants.search.get(
            Auth0Contracts1.ClientGrants.Search.Request.GetQuery(q: q, parser: parser, fields: fields, includeFields: includeFields, take: take, from: from, sort: sort)
        )
    }
}
