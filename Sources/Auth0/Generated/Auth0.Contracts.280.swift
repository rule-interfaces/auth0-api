public import Auth0_Types

extension Auth0.Path {
    public struct Organization: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
    }
}

extension Auth0.Path {
    public func organization(_ organizationId: String) -> Auth0.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}
