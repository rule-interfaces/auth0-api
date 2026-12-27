public import Auth0_Types

extension Auth0.Path.Users.Item.EffectivePermissions {
    public struct Sources: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.EffectivePermissions {
    public var sources: Auth0.Path.Users.Item.EffectivePermissions.Sources { .init(contract: contract, id: id) }
}
