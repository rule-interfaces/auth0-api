public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Organizations.Item {
    public struct DiscoveryDomainsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let discoveryDomainId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func discoveryDomains(_ discoveryDomainId: String) -> Auth0.Path.Organizations.Item.DiscoveryDomainsStep { .init(contract: contract, id: id, discoveryDomainId: discoveryDomainId) }
}

extension Auth0.Path.Organizations.Item.DiscoveryDomainsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationDiscoveryDomainResponseContent {
        try await self.contract.organizations.discoveryDomains.get(id: self.id, discoveryDomainId: self.discoveryDomainId)
    }

    public func update(
        status: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update.Status? = nil,
        useForOrganizationDiscovery: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationDiscoveryDomainResponseContent {
        try await self.contract.organizations.discoveryDomains.update(
            id: self.id,
            discoveryDomainId: self.discoveryDomainId,
            Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update(status: status, useForOrganizationDiscovery: useForOrganizationDiscovery)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.organizations.discoveryDomains.delete(id: self.id, discoveryDomainId: self.discoveryDomainId) }
}
