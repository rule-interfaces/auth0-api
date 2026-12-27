public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts3.Organizations.DiscoveryDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Name: Name.Interface, Sendable {
        public protocol Interface {
            func get(id: String, discoveryDomain: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationDiscoveryDomainByNameResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Name: HTTP.Interface {}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Name.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "discovery-domains/name"
        \.discoveryDomain
    }
}
