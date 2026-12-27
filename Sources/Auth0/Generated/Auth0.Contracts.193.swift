import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles.Sources {
    public struct Groups: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let userId: String
    }
}

extension Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles.Sources {
    public var groups: Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles.Sources.Groups { .init(contract: contract, id: id, userId: userId) }
}

extension Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles.Sources.Groups {
    public func list(roleId: String, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationMemberRoleSourceGroupsResponseContent {
        try await self.contract.organizations.members.effectiveRoles.sources.groups.list(
            id: self.id,
            userId: self.userId,
            Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources.Groups.Request.ListQuery(roleId: roleId, from: from, take: take)
        )
    }
}
