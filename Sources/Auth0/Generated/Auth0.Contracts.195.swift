public import Auth0_Types

extension Auth0.Path.Organizations.Item {
    public struct RolesStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let roleId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func roles(_ roleId: String) -> Auth0.Path.Organizations.Item.RolesStep { .init(contract: contract, id: id, roleId: roleId) }
}
