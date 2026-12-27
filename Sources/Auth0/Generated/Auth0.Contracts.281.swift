public import Auth0_Types

extension Auth0.Path.Organization {
    public struct Roles: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
    }
}

extension Auth0.Path.Organization {
    public var roles: Auth0.Path.Organization.Roles { .init(contract: contract, organizationId: organizationId) }
}
