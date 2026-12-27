public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject4Options: Hashable, Sendable, JSON.Coded {
        public var adfsServer: String?
        public var certRolloverNotification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domainAliases: [String]?
        @Named("entityId")
        public var entityId: String?
        @Named("fedMetadataXml")
        public var fedMetadataXml: String?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nonPersistentAttrs: [String]?
        public var prevThumbprints: [String]?
        public var setUserRootAttributes: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options.SetUserRootAttributes?
        public var shouldTrustEmailVerifiedConnection: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options.ShouldTrustEmailVerifiedConnection?
        @Named("signInEndpoint")
        public var signInEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tenantDomain: String?
        public var thumbprints: [String]?
        public var upstreamParams: JSON?
        public var userIdAttribute: String?

        public init(
            adfsServer: String? = nil,
            certRolloverNotification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domainAliases: [String]? = nil,
            entityId: String? = nil,
            fedMetadataXml: String? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nonPersistentAttrs: [String]? = nil,
            prevThumbprints: [String]? = nil,
            setUserRootAttributes: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options.SetUserRootAttributes? = nil,
            shouldTrustEmailVerifiedConnection: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options.ShouldTrustEmailVerifiedConnection? = nil,
            signInEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tenantDomain: String? = nil,
            thumbprints: [String]? = nil,
            upstreamParams: JSON? = nil,
            userIdAttribute: String? = nil
        ) {
            self.adfsServer = adfsServer
            self.certRolloverNotification = certRolloverNotification
            self.domainAliases = domainAliases
            self.entityId = entityId
            self.fedMetadataXml = fedMetadataXml
            self.iconUrl = iconUrl
            self.nonPersistentAttrs = nonPersistentAttrs
            self.prevThumbprints = prevThumbprints
            self.setUserRootAttributes = setUserRootAttributes
            self.shouldTrustEmailVerifiedConnection = shouldTrustEmailVerifiedConnection
            self.signInEndpoint = signInEndpoint
            self.tenantDomain = tenantDomain
            self.thumbprints = thumbprints
            self.upstreamParams = upstreamParams
            self.userIdAttribute = userIdAttribute
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options.SetUserRootAttributes {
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

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options.ShouldTrustEmailVerifiedConnection {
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

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4Options {
    public enum ShouldTrustEmailVerifiedConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neverSetEmailsAsVerified
        case alwaysSetEmailsAsVerified
        case other(String)
    }
}
