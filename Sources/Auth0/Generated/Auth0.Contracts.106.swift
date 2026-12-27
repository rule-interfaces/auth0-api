import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path {
    public struct Grants: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var grants: Auth0.Path.Grants { .init(contract: contract) }
}

extension Auth0.Path.Grants {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        includeTotals: Bool? = nil,
        userId: String? = nil,
        clientId: String? = nil,
        audience: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListUserGrantsResponseContent {
        try await self.contract.grants.list(
            Auth0Contracts2.Grants.Request.ListQuery(perPage: perPage, page: page, includeTotals: includeTotals, userId: userId, clientId: clientId, audience: audience)
        )
    }

    public func delete(userId: String) async throws(Auth0.Failure) { try await self.contract.grants.delete(Auth0Contracts2.Grants.Request.DeleteQuery(userId: userId)) }
}
