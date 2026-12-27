public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationDiscoveryDomainsResponseContent: Hashable, Sendable, JSON.Coded {
        public var domains: [Auth0.OrganizationDiscoveryDomain]
        public var next: String?

        public init(domains: [Auth0.OrganizationDiscoveryDomain], next: String? = nil) {
            self.domains = domains
            self.next = next
        }
    }
}
