public import Auth0_Types

extension Auth0.Path.Organizations.Item {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var roles: Auth0.Path.Organizations.Item.Roles { .init(contract: contract, id: id) }
}
