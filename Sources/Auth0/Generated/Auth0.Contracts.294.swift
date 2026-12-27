public import Auth0_Types

extension Auth0.Path {
    public struct SelfServiceProfile: Sendable {
        package let contract: Auth0Contracts.API
        package let profileId: String
    }
}

extension Auth0.Path {
    public func selfServiceProfile(_ profileId: String) -> Auth0.Path.SelfServiceProfile { .init(contract: contract, profileId: profileId) }
}
