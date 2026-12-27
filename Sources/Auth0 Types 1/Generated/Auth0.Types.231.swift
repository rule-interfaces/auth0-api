public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_3986
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionUpdatedPreviousObject5Options: Hashable, Sendable, JSON.Coded {
        @Named("agentIP")
        public var agentIp: String?
        @Named("agentMode")
        public var agentMode: Bool?
        @Named("agentVersion")
        public var agentVersion: String?
        public var bruteForceProtection: Bool?
        @Named("certAuth")
        public var certAuth: Bool?
        public var certs: [String]?
        public var disableCache: Bool?
        public var disableSelfServiceChangePassword: Bool?
        public var domainAliases: [String]?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var ips: [String]?
        public var kerberos: Bool?
        public var kerberosOnly: Bool?
        public var nonPersistentAttrs: [String]?
        public var setUserRootAttributes: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5Options.SetUserRootAttributes?
        @Named("signInEndpoint")
        public var signInEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tenantDomain: Coder::Coder.Text<Domain::Domain>?
        public var thumbprints: [String]?
        public var upstreamParams: JSON?

        public init(
            agentIp: String? = nil,
            agentMode: Bool? = nil,
            agentVersion: String? = nil,
            bruteForceProtection: Bool? = nil,
            certAuth: Bool? = nil,
            certs: [String]? = nil,
            disableCache: Bool? = nil,
            disableSelfServiceChangePassword: Bool? = nil,
            domainAliases: [String]? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ips: [String]? = nil,
            kerberos: Bool? = nil,
            kerberosOnly: Bool? = nil,
            nonPersistentAttrs: [String]? = nil,
            setUserRootAttributes: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5Options.SetUserRootAttributes? = nil,
            signInEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tenantDomain: Coder::Coder.Text<Domain::Domain>? = nil,
            thumbprints: [String]? = nil,
            upstreamParams: JSON? = nil
        ) {
            self.agentIp = agentIp
            self.agentMode = agentMode
            self.agentVersion = agentVersion
            self.bruteForceProtection = bruteForceProtection
            self.certAuth = certAuth
            self.certs = certs
            self.disableCache = disableCache
            self.disableSelfServiceChangePassword = disableSelfServiceChangePassword
            self.domainAliases = domainAliases
            self.iconUrl = iconUrl
            self.ips = ips
            self.kerberos = kerberos
            self.kerberosOnly = kerberosOnly
            self.nonPersistentAttrs = nonPersistentAttrs
            self.setUserRootAttributes = setUserRootAttributes
            self.signInEndpoint = signInEndpoint
            self.tenantDomain = tenantDomain
            self.thumbprints = thumbprints
            self.upstreamParams = upstreamParams
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5Options.SetUserRootAttributes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on_each_login": .onEachLogin
            case "on_first_login": .onFirstLogin
            case "never_on_login": .neverOnLogin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onEachLogin: "on_each_login"
        case .onFirstLogin: "on_first_login"
        case .neverOnLogin: "never_on_login"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5Options {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}
