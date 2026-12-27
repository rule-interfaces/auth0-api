import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.SelfServiceProfile {
    public struct SsoTicketStep: Sendable {
        package let contract: Auth0Contracts.API
        package let profileId: String
        package let id: String
    }
}

extension Auth0.Path.SelfServiceProfile {
    public func ssoTicket(_ id: String) -> Auth0.Path.SelfServiceProfile.SsoTicketStep { .init(contract: contract, profileId: profileId, id: id) }
}

extension Auth0.Path.SelfServiceProfile.SsoTicketStep {
    public func revoke() async throws(Auth0.Failure) { try await self.contract.selfServiceProfiles.ssoTicket.revoke(profileId: self.profileId, id: self.id) }
}
