public import Auth0_Types

extension Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles {
    public struct Sources: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let userId: String
    }
}

extension Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles {
    public var sources: Auth0.Path.Organizations.Item.MembersStep.EffectiveRoles.Sources { .init(contract: contract, id: id, userId: userId) }
}
