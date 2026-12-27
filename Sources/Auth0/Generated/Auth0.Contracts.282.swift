import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organization {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
    }
}

extension Auth0.Path.Organization {
    public var groups: Auth0.Path.Organization.Groups { .init(contract: contract, organizationId: organizationId) }
}

extension Auth0.Path.Organization.Groups {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationGroupsResponseContent {
        try await self.contract.organizations.groups.list(organizationId: self.organizationId, Auth0Contracts3.Organizations.Groups.Request.ListQuery(from: from, take: take))
    }
}
