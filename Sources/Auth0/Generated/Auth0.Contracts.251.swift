public import Auth0_Types

extension Auth0.Path.Users.Item.EffectiveRoles {
    public struct Sources: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.EffectiveRoles {
    public var sources: Auth0.Path.Users.Item.EffectiveRoles.Sources { .init(contract: contract, id: id) }
}
