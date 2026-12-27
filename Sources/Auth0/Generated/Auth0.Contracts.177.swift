public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4

extension Auth0.Path.Organizations.Item {
    public struct DiscoveryDomains: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item {
    public var discoveryDomains: Auth0.Path.Organizations.Item.DiscoveryDomains { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item.DiscoveryDomains {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListOrganizationDiscoveryDomainsResponseContent {
        try await self.contract.organizations.discoveryDomains.list(id: self.id, Auth0Contracts3.Organizations.DiscoveryDomains.Request.ListQuery(from: from, take: take))
    }

    public func create(
        domain: String,
        status: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create.Status? = nil,
        useForOrganizationDiscovery: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateOrganizationDiscoveryDomainResponseContent {
        try await self.contract.organizations.discoveryDomains.create(
            id: self.id,
            Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create(domain: domain, status: status, useForOrganizationDiscovery: useForOrganizationDiscovery)
        )
    }
}
