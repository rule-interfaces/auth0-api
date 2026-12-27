import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Organization.GroupsStep {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
        package let groupId: String
    }
}

extension Auth0.Path.Organization.GroupsStep {
    public var roles: Auth0.Path.Organization.GroupsStep.Roles { .init(contract: contract, organizationId: organizationId, groupId: groupId) }
}

extension Auth0.Path.Organization.GroupsStep.Roles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationGroupRolesResponseContent {
        try await self.contract.organizations.groups.roles.list(
            organizationId: self.organizationId,
            groupId: self.groupId,
            Auth0Contracts3.Organizations.Groups.Roles.Request.ListQuery(from: from, take: take)
        )
    }

    public func create(roles: [String]) async throws(Auth0.Failure) {
        try await self.contract.organizations.groups.roles.create(organizationId: self.organizationId, groupId: self.groupId, Auth0Contracts3.Organizations.Groups.Roles.Request.Create(roles: roles))
    }

    public func delete(roles: [String]) async throws(Auth0.Failure) {
        try await self.contract.organizations.groups.roles.delete(organizationId: self.organizationId, groupId: self.groupId, Auth0Contracts3.Organizations.Groups.Roles.Request.Delete(roles: roles))
    }
}
