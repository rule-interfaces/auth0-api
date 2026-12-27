import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6
public import JSON

extension Auth0.Path.Organizations.Item {
    public struct Members: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var members: Auth0.Path.Organizations.Item.Members { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.Members {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListOrganizationMembersResponseContent {
        try await self.contract.organizations.members.list(
            id: self.id,
            Auth0Contracts3.Organizations.Members.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, from: from, take: take, fields: fields, includeFields: includeFields)
        )
    }

    public func create(members: [String], additional: [String: JSON] = [:]) async throws(Auth0.Failure) {
        try await self.contract.organizations.members.create(id: self.id, Auth0Contracts3.Organizations.Members.Request.Create(members: members, additional: additional))
    }

    public func delete(members: [String], additional: [String: JSON] = [:]) async throws(Auth0.Failure) {
        try await self.contract.organizations.members.delete(id: self.id, Auth0Contracts3.Organizations.Members.Request.Delete(members: members, additional: additional))
    }
}
