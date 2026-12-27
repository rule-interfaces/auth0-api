public import Auth0_Types

extension Auth0.Path.SelfServiceProfile {
    public struct SsoTicket: Sendable {
        package let contract: Auth0Contracts.API
        package let profileId: String
    }
}

extension Auth0.Path.SelfServiceProfile {
    public var ssoTicket: Auth0.Path.SelfServiceProfile.SsoTicket { .init(contract: contract, profileId: profileId) }
}
