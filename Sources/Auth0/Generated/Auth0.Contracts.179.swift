import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Organizations.Item.DiscoveryDomains {
    public struct NameStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let discoveryDomain: String
    }
}

extension Auth0.Path.Organizations.Item.DiscoveryDomains {
    public func name(_ discoveryDomain: String) -> Auth0.Path.Organizations.Item.DiscoveryDomains.NameStep { .init(contract: contract, id: id, discoveryDomain: discoveryDomain) }
}

extension Auth0.Path.Organizations.Item.DiscoveryDomains.NameStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationDiscoveryDomainByNameResponseContent {
        try await self.contract.organizations.discoveryDomains.name.get(id: self.id, discoveryDomain: self.discoveryDomain)
    }
}
