public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSelfServiceProfileResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var userAttributes: [Auth0.SelfServiceProfileUserAttribute]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var branding: Auth0.SelfServiceProfileBrandingProperties?
        public var allowedStrategies: [Auth0.CreateSelfServiceProfileResponseContent.AllowedStrategies]?
        public var userAttributeProfileId: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            userAttributes: [Auth0.SelfServiceProfileUserAttribute]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            branding: Auth0.SelfServiceProfileBrandingProperties? = nil,
            allowedStrategies: [Auth0.CreateSelfServiceProfileResponseContent.AllowedStrategies]? = nil,
            userAttributeProfileId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.userAttributes = userAttributes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.branding = branding
            self.allowedStrategies = allowedStrategies
            self.userAttributeProfileId = userAttributeProfileId
        }
    }
}

extension Auth0.CreateSelfServiceProfileResponseContent.AllowedStrategies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "samlp": .samlp
            case "waad": .waad
            case "google-apps": .googleApps
            case "adfs": .adfs
            case "okta": .okta
            case "auth0-samlp": .auth0Samlp
            case "okta-samlp": .oktaSamlp
            case "keycloak-samlp": .keycloakSamlp
            case "pingfederate": .pingfederate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .samlp: "samlp"
        case .waad: "waad"
        case .googleApps: "google-apps"
        case .adfs: "adfs"
        case .okta: "okta"
        case .auth0Samlp: "auth0-samlp"
        case .oktaSamlp: "okta-samlp"
        case .keycloakSamlp: "keycloak-samlp"
        case .pingfederate: "pingfederate"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateSelfServiceProfileResponseContent {
    public enum AllowedStrategies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case samlp
        case waad
        case googleApps
        case adfs
        case okta
        case auth0Samlp
        case oktaSamlp
        case keycloakSamlp
        case pingfederate
        case other(String)
    }
}
