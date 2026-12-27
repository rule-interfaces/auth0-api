import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var groups: Auth0.Path.Groups { .init(contract: contract) }
}

extension Auth0.Path.Groups {
    public func list(
        connectionId: String? = nil,
        name: String? = nil,
        externalId: String? = nil,
        search: String? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListGroupsResponseContent {
        try await self.contract.groups.list(
            Auth0Contracts2.Groups.Request.ListQuery(
                connectionId: connectionId,
                name: name,
                externalId: externalId,
                search: search,
                fields: fields,
                includeFields: includeFields,
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                from: from,
                take: take
            )
        )
    }
}
