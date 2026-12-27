import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item.MembersStep {
    public struct EffectiveRoles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let userId: String
    }
}

extension Auth0.Path.Organizations.Item.MembersStep {
    public var effectiveRoles: Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles { .init(contract: contract, id: id, userId: userId) }
}

extension Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationMemberEffectiveRolesResponseContent {
        try await self.contract.organizations.members.effectiveRoles.list(
            id: self.id,
            userId: self.userId,
            Auth0Contracts3.Organizations.Members.EffectiveRoles.Request.ListQuery(from: from, take: take)
        )
    }
}
