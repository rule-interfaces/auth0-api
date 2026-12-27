import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item.RolesStep {
    public struct Members: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let roleId: String
    }
}

extension Auth0.Path.Organizations.Item.RolesStep {
    public var members: Auth0.Path.Organizations.Item.RolesStep.Members { .init(contract: contract, id: id, roleId: roleId) }
}

extension Auth0.Path.Organizations.Item.RolesStep.Members {
    public func list(from: String? = nil, take: Int64? = nil, fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationRoleMembersResponseContent {
        try await self.contract.organizations.roles.members.list(
            id: self.id,
            roleId: self.roleId,
            Auth0Contracts3.Organizations.Roles.Members.Request.ListQuery(from: from, take: take, fields: fields, includeFields: includeFields)
        )
    }
}
