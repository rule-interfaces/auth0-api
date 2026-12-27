public import Auth0_Types

extension Auth0.Path.Organization {
    public struct RolesStep: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
        package let roleId: String
    }
}

extension Auth0.Path.Organization {
    public func roles(_ roleId: String) -> Auth0.Path.Organization.RolesStep { .init(contract: contract, organizationId: organizationId, roleId: roleId) }
}
