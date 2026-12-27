import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.User {
    public struct Sessions: Sendable {
        package let contract: Auth0Contracts.API
        package let userId: String
    }
}

extension Auth0.Path.User {
    public var sessions: Auth0.Path.User.Sessions { .init(contract: contract, userId: userId) }
}

extension Auth0.Path.User.Sessions {
    public func list(includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListUserSessionsPaginatedResponseContent {
        try await self.contract.users.sessions.list(userId: self.userId, Auth0Contracts4.Users.Sessions.Request.ListQuery(includeTotals: includeTotals, from: from, take: take))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.users.sessions.delete(userId: self.userId) }
}
