public import Auth0_Types

extension Auth0.Path.Organization {
    public struct GroupsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let organizationId: String
        package let groupId: String
    }
}

extension Auth0.Path.Organization {
    public func groups(_ groupId: String) -> Auth0.Path.Organization.GroupsStep { .init(contract: contract, organizationId: organizationId, groupId: groupId) }
}
