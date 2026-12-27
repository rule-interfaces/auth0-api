import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item {
    public struct InvitationsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let invitationId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func invitations(_ invitationId: String) -> Auth0.Path.Organizations.Item.InvitationsStep { .init(contract: contract, id: id, invitationId: invitationId) }
}

extension Auth0.Path.Organizations.Item.InvitationsStep {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetOrganizationInvitationResponseContent {
        try await self.contract.organizations.invitations.get(
            id: self.id,
            invitationId: self.invitationId,
            Auth0Contracts3.Organizations.Invitations.Request.GetQuery(fields: fields, includeFields: includeFields)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.organizations.invitations.delete(id: self.id, invitationId: self.invitationId) }
}
