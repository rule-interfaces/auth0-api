import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Users.Item {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var groups: Auth0.Path.Users.Item.Groups { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Groups {
    public func get(
        fields: String? = nil,
        includeFields: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.GetUserGroupsResponseContent {
        try await self.contract.users.groups.get(
            id: self.id,
            Auth0Contracts4.Users.Groups.Request.GetQuery(fields: fields, includeFields: includeFields, page: page, perPage: perPage, includeTotals: includeTotals, from: from, take: take)
        )
    }
}
