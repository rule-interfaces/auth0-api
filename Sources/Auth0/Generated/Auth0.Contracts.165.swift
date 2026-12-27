import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path {
    public struct Logs: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var logs: Auth0.Path.Logs { .init(contract: contract) }
}

extension Auth0.Path.Logs {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        sort: String? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil,
        search: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListLogResponseContent {
        try await self.contract.logs.list(
            Auth0Contracts3.Logs.Request.ListQuery(
                page: page,
                perPage: perPage,
                sort: sort,
                fields: fields,
                includeFields: includeFields,
                includeTotals: includeTotals,
                from: from,
                take: take,
                search: search
            )
        )
    }
}
