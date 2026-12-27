public import Auth0_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionUpdatedPreviousObject7Options: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var apiEnableUsers: Bool?
        public var appDomain: String?
        public var appId: String?
        public var basicProfile: Bool?
        public var certRolloverNotification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?
        public var domainAliases: [String]?
        public var extGroups: Bool?
        public var extNestedGroups: Bool?
        public var extProfile: Bool?
        public var federatedConnectionsAccessTokens: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7OptionsFederatedConnectionsAccessTokens?
        public var granted: Bool?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var identityApi: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.IdentityApi?
        public var maxGroupsToRetrieve: String?
        public var nonPersistentAttrs: [String]?
        public var scope: [String]?
        public var setUserRootAttributes: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.SetUserRootAttributes?
        public var shouldTrustEmailVerifiedConnection: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.ShouldTrustEmailVerifiedConnection?
        public var tenantDomain: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7OptionsTenantDomain?
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var thumbprints: [String]?
        public var upstreamParams: JSON?
        public var useWsfed: Bool?
        @Named("useCommonEndpoint")
        public var useCommonEndpoint: Bool?
        public var useridAttribute: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.UseridAttribute?
        public var waadProtocol: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.WaadProtocol?

        public init(
            clientId: String,
            apiEnableUsers: Bool? = nil,
            appDomain: String? = nil,
            appId: String? = nil,
            basicProfile: Bool? = nil,
            certRolloverNotification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil,
            domainAliases: [String]? = nil,
            extGroups: Bool? = nil,
            extNestedGroups: Bool? = nil,
            extProfile: Bool? = nil,
            federatedConnectionsAccessTokens: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7OptionsFederatedConnectionsAccessTokens? = nil,
            granted: Bool? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            identityApi: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.IdentityApi? = nil,
            maxGroupsToRetrieve: String? = nil,
            nonPersistentAttrs: [String]? = nil,
            scope: [String]? = nil,
            setUserRootAttributes: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.SetUserRootAttributes? = nil,
            shouldTrustEmailVerifiedConnection: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.ShouldTrustEmailVerifiedConnection? = nil,
            tenantDomain: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7OptionsTenantDomain? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            thumbprints: [String]? = nil,
            upstreamParams: JSON? = nil,
            useWsfed: Bool? = nil,
            useCommonEndpoint: Bool? = nil,
            useridAttribute: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.UseridAttribute? = nil,
            waadProtocol: Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.WaadProtocol? = nil
        ) {
            self.clientId = clientId
            self.apiEnableUsers = apiEnableUsers
            self.appDomain = appDomain
            self.appId = appId
            self.basicProfile = basicProfile
            self.certRolloverNotification = certRolloverNotification
            self.domain = domain
            self.domainAliases = domainAliases
            self.extGroups = extGroups
            self.extNestedGroups = extNestedGroups
            self.extProfile = extProfile
            self.federatedConnectionsAccessTokens = federatedConnectionsAccessTokens
            self.granted = granted
            self.iconUrl = iconUrl
            self.identityApi = identityApi
            self.maxGroupsToRetrieve = maxGroupsToRetrieve
            self.nonPersistentAttrs = nonPersistentAttrs
            self.scope = scope
            self.setUserRootAttributes = setUserRootAttributes
            self.shouldTrustEmailVerifiedConnection = shouldTrustEmailVerifiedConnection
            self.tenantDomain = tenantDomain
            self.tenantId = tenantId
            self.thumbprints = thumbprints
            self.upstreamParams = upstreamParams
            self.useWsfed = useWsfed
            self.useCommonEndpoint = useCommonEndpoint
            self.useridAttribute = useridAttribute
            self.waadProtocol = waadProtocol
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.IdentityApi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "microsoft-identity-platform-v2.0": .microsoftIdentityPlatformV20
            case "azure-active-directory-v1.0": .azureActiveDirectoryV10
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .microsoftIdentityPlatformV20: "microsoft-identity-platform-v2.0"
        case .azureActiveDirectoryV10: "azure-active-directory-v1.0"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.SetUserRootAttributes {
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

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.ShouldTrustEmailVerifiedConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never_set_emails_as_verified": .neverSetEmailsAsVerified
            case "always_set_emails_as_verified": .alwaysSetEmailsAsVerified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .neverSetEmailsAsVerified: "never_set_emails_as_verified"
        case .alwaysSetEmailsAsVerified: "always_set_emails_as_verified"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.UseridAttribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oid": .oid
            case "sub": .sub
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oid: "oid"
        case .sub: "sub"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options.WaadProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ws-federation": .wsFederation
            case "openid-connect": .openidConnect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wsFederation: "ws-federation"
        case .openidConnect: "openid-connect"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options {
    public enum IdentityApi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microsoftIdentityPlatformV20
        case azureActiveDirectoryV10
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options {
    public enum ShouldTrustEmailVerifiedConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neverSetEmailsAsVerified
        case alwaysSetEmailsAsVerified
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options {
    public enum UseridAttribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oid
        case sub
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7Options {
    public enum WaadProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wsFederation
        case openidConnect
        case other(String)
    }
}
