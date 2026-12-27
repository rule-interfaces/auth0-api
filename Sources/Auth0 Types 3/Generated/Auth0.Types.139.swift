public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionUpdatedPreviousObject6Options: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var adminAccessTokenExpiresin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowSettingLoginScopes: Bool?
        public var apiEnableGroups: Bool?
        public var apiEnableUsers: Bool?
        public var domain: String?
        public var domainAliases: [String]?
        public var email: Bool?
        public var extAgreedTerms: Bool?
        public var extGroups: Bool?
        public var extGroupsExtended: Bool?
        public var extIsAdmin: Bool?
        public var extIsSuspended: Bool?
        public var federatedConnectionsAccessTokens: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6OptionsFederatedConnectionsAccessTokens?
        public var handleLoginFromSocial: Bool?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var mapUserIdToId: Bool?
        public var nonPersistentAttrs: [String]?
        public var profile: Bool?
        public var scope: [String]?
        public var setUserRootAttributes: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6Options.SetUserRootAttributes?
        public var tenantDomain: String?
        public var upstreamParams: JSON?

        public init(
            clientId: String,
            adminAccessTokenExpiresin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowSettingLoginScopes: Bool? = nil,
            apiEnableGroups: Bool? = nil,
            apiEnableUsers: Bool? = nil,
            domain: String? = nil,
            domainAliases: [String]? = nil,
            email: Bool? = nil,
            extAgreedTerms: Bool? = nil,
            extGroups: Bool? = nil,
            extGroupsExtended: Bool? = nil,
            extIsAdmin: Bool? = nil,
            extIsSuspended: Bool? = nil,
            federatedConnectionsAccessTokens: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6OptionsFederatedConnectionsAccessTokens? = nil,
            handleLoginFromSocial: Bool? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            mapUserIdToId: Bool? = nil,
            nonPersistentAttrs: [String]? = nil,
            profile: Bool? = nil,
            scope: [String]? = nil,
            setUserRootAttributes: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6Options.SetUserRootAttributes? = nil,
            tenantDomain: String? = nil,
            upstreamParams: JSON? = nil
        ) {
            self.clientId = clientId
            self.adminAccessTokenExpiresin = adminAccessTokenExpiresin
            self.allowSettingLoginScopes = allowSettingLoginScopes
            self.apiEnableGroups = apiEnableGroups
            self.apiEnableUsers = apiEnableUsers
            self.domain = domain
            self.domainAliases = domainAliases
            self.email = email
            self.extAgreedTerms = extAgreedTerms
            self.extGroups = extGroups
            self.extGroupsExtended = extGroupsExtended
            self.extIsAdmin = extIsAdmin
            self.extIsSuspended = extIsSuspended
            self.federatedConnectionsAccessTokens = federatedConnectionsAccessTokens
            self.handleLoginFromSocial = handleLoginFromSocial
            self.iconUrl = iconUrl
            self.mapUserIdToId = mapUserIdToId
            self.nonPersistentAttrs = nonPersistentAttrs
            self.profile = profile
            self.scope = scope
            self.setUserRootAttributes = setUserRootAttributes
            self.tenantDomain = tenantDomain
            self.upstreamParams = upstreamParams
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6Options.SetUserRootAttributes {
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

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6Options {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}
