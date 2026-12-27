import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organization.RolesStep {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
        package let roleId: String
    }
}

extension Auth0.Path.Organization.RolesStep {
    public var groups: Auth0.Path.Organization.RolesStep.Groups { .init(contract: contract, organizationId: organizationId, roleId: roleId) }
}

extension Auth0.Path.Organization.RolesStep.Groups {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationRoleGroupsResponseContent {
        try await self.contract.organizations.roles.groups.list(
            organizationId: self.organizationId,
            roleId: self.roleId,
            Auth0Contracts3.Organizations.Roles.Groups.Request.ListQuery(from: from, take: take)
        )
    }
}
