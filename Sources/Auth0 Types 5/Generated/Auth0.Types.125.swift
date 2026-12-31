public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Coder
public import Domain
public import JSON
import JSON_Domain
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAclMatch: Hashable, Sendable, JSON.Coded {
        public var asns: [Int64]?
        public var auth0Managed: [String]?
        public var geoCountryCodes: [String]?
        public var geoSubdivisionCodes: [String]?
        public var ipv4Cidrs: [Auth0.NetworkACLMatchIpv4Cidr]?
        public var ipv6Cidrs: [Auth0.NetworkACLMatchIpv6Cidr]?
        public var ja3Fingerprints: [String]?
        public var ja4Fingerprints: [String]?
        public var userAgents: [String]?
        public var hostnames: [Coder::Coder.Text<Domain::Domain>]?
        public var connectingIpv4Cidrs: [Auth0.NetworkACLMatchConnectingIpv4Cidr]?
        public var connectingIpv6Cidrs: [Auth0.NetworkACLMatchConnectingIpv6Cidr]?
        public var httpMessageSignature: Auth0.NetworkAclHttpMessageSignature?

        public init(
            asns: [Int64]? = nil,
            auth0Managed: [String]? = nil,
            geoCountryCodes: [String]? = nil,
            geoSubdivisionCodes: [String]? = nil,
            ipv4Cidrs: [Auth0.NetworkACLMatchIpv4Cidr]? = nil,
            ipv6Cidrs: [Auth0.NetworkACLMatchIpv6Cidr]? = nil,
            ja3Fingerprints: [String]? = nil,
            ja4Fingerprints: [String]? = nil,
            userAgents: [String]? = nil,
            hostnames: [Coder::Coder.Text<Domain::Domain>]? = nil,
            connectingIpv4Cidrs: [Auth0.NetworkACLMatchConnectingIpv4Cidr]? = nil,
            connectingIpv6Cidrs: [Auth0.NetworkACLMatchConnectingIpv6Cidr]? = nil,
            httpMessageSignature: Auth0.NetworkAclHttpMessageSignature? = nil
        ) {
            self.asns = asns
            self.auth0Managed = auth0Managed
            self.geoCountryCodes = geoCountryCodes
            self.geoSubdivisionCodes = geoSubdivisionCodes
            self.ipv4Cidrs = ipv4Cidrs
            self.ipv6Cidrs = ipv6Cidrs
            self.ja3Fingerprints = ja3Fingerprints
            self.ja4Fingerprints = ja4Fingerprints
            self.userAgents = userAgents
            self.hostnames = hostnames
            self.connectingIpv4Cidrs = connectingIpv4Cidrs
            self.connectingIpv6Cidrs = connectingIpv6Cidrs
            self.httpMessageSignature = httpMessageSignature
        }
    }
}
