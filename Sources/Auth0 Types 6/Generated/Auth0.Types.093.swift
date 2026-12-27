public import Auth0_Types_1
public import Auth0_Types_5
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var catalogId: String?
        public var urlSlug: String?
        public var partnerId: String?
        public var name: String?
        public var description: String?
        public var shortDescription: String?
        public var logo: String?
        public var featureType: Auth0.Integration.FeatureType?
        public var termsOfUseUrl: String?
        public var privacyPolicyUrl: String?
        public var publicSupportLink: String?
        public var currentRelease: Auth0.IntegrationRelease?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            catalogId: String? = nil,
            urlSlug: String? = nil,
            partnerId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            shortDescription: String? = nil,
            logo: String? = nil,
            featureType: Auth0.Integration.FeatureType? = nil,
            termsOfUseUrl: String? = nil,
            privacyPolicyUrl: String? = nil,
            publicSupportLink: String? = nil,
            currentRelease: Auth0.IntegrationRelease? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.catalogId = catalogId
            self.urlSlug = urlSlug
            self.partnerId = partnerId
            self.name = name
            self.description = description
            self.shortDescription = shortDescription
            self.logo = logo
            self.featureType = featureType
            self.termsOfUseUrl = termsOfUseUrl
            self.privacyPolicyUrl = privacyPolicyUrl
            self.publicSupportLink = publicSupportLink
            self.currentRelease = currentRelease
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.Integration.FeatureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unspecified": .unspecified
            case "action": .action
            case "social_connection": .socialConnection
            case "log_stream": .logStream
            case "sso_integration": .ssoIntegration
            case "sms_provider": .smsProvider
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "unspecified"
        case .action: "action"
        case .socialConnection: "social_connection"
        case .logStream: "log_stream"
        case .ssoIntegration: "sso_integration"
        case .smsProvider: "sms_provider"
        case .other(let value): value
        }
    }
}

extension Auth0.Integration {
    public enum FeatureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case action
        case socialConnection
        case logStream
        case ssoIntegration
        case smsProvider
        case other(String)
    }
}
