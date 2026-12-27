import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Users.Item {
    public struct Logs: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var logs: Auth0.Path.Users.Item.Logs { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Logs {
    public func list(page: Int64? = nil, perPage: Int64? = nil, sort: String? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.UserListLogResponseContent {
        try await self.contract.users.logs.list(id: self.id, Auth0Contracts4.Users.Logs.Request.ListQuery(page: page, perPage: perPage, sort: sort, includeTotals: includeTotals))
    }
}
