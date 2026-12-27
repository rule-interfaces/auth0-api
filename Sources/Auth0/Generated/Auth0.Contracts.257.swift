public import Auth0_Types

extension Auth0.Path.Users.Item {
    public struct Multifactor: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var multifactor: Auth0.Path.Users.Item.Multifactor { .init(contract: contract, id: id) }
}
