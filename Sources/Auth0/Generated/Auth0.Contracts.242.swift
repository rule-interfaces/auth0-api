public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path {
    public struct Users: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var users: Auth0.Path.Users { .init(contract: contract) }
}

extension Auth0.Path.Users {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        sort: String? = nil,
        connection: String? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        q: String? = nil,
        searchEngine: Auth0Contracts4.Users.Request.ListQuery.SearchEngine? = nil,
        primaryOrder: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListUsersResponseContent {
        try await self.contract.users.list(
            Auth0Contracts4.Users.Request.ListQuery(
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                sort: sort,
                connection: connection,
                fields: fields,
                includeFields: includeFields,
                q: q,
                searchEngine: searchEngine,
                primaryOrder: primaryOrder
            )
        )
    }

    public func create(_ headers: Auth0Contracts4.Users.Request.CreateHeaders, _ request: Auth0Contracts4.Users.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateUserResponseContent {
        try await self.contract.users.create(headers, request)
    }
}
