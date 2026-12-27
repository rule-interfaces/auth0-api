public import Auth0_Types

extension Auth0.Path.Users.Item.Multifactor {
    public struct Actions: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.Multifactor {
    public var actions: Auth0.Path.Users.Item.Multifactor.Actions { .init(contract: contract, id: id) }
}
