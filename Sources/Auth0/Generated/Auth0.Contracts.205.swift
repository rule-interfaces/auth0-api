public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.ResourceServers {
    public struct Search: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.ResourceServers {
    public var search: Auth0.Path.ResourceServers.Search { .init(contract: contract) }
}

extension Auth0.Path.ResourceServers.Search {
    public func get(
        q: String? = nil,
        parser: Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Parser? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        take: Int64? = nil,
        from: String? = nil,
        sort: Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Sort? = nil
    ) async throws(Auth0.Failure) -> Auth0.SearchResourceServersResponseContent {
        try await self.contract.resourceServers.search.get(
            Auth0Contracts3.ResourceServers.Search.Request.GetQuery(q: q, parser: parser, fields: fields, includeFields: includeFields, take: take, from: from, sort: sort)
        )
    }
}
