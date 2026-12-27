public import Auth0_Types

extension Auth0.Path.Organizations.Item.DiscoveryDomains {
    public struct Name: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations.Item.DiscoveryDomains {
    public var name: Auth0.Path.Organizations.Item.DiscoveryDomains.Name { .init(contract: contract, id: id) }
}
