import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Organizations.Item.MembersStep {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let userId: String
    }
}

extension Auth0.Path.Organizations.Item.MembersStep {
    public var roles: Auth0.Path.Organizations.Item.MembersStep.Roles { .init(contract: contract, id: id, userId: userId) }
}

extension Auth0.Path.Organizations.Item.MembersStep.Roles {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationMemberRolesResponseContent {
        try await self.contract.organizations.members.roles.list(
            id: self.id,
            userId: self.userId,
            Auth0Contracts3.Organizations.Members.Roles.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals)
        )
    }

    public func create(roles: [String]) async throws(Auth0.Failure) {
        try await self.contract.organizations.members.roles.create(id: self.id, userId: self.userId, Auth0Contracts3.Organizations.Members.Roles.Request.Create(roles: roles))
    }

    public func delete(roles: [String]) async throws(Auth0.Failure) {
        try await self.contract.organizations.members.roles.delete(id: self.id, userId: self.userId, Auth0Contracts3.Organizations.Members.Roles.Request.Delete(roles: roles))
    }
}
