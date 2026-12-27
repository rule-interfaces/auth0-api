public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelfServiceProfiles: SelfServiceProfiles.Interface, Sendable {
        public protocol Interface {
            var customText: Auth0Contracts4.SelfServiceProfiles.CustomText { get }
            var ssoTicket: Auth0Contracts4.SelfServiceProfiles.SsoTicket { get }
            func list(_ query: Auth0Contracts4.SelfServiceProfiles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListSelfServiceProfilesResponseContent
            func create(_ request: Auth0Contracts4.SelfServiceProfiles.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateSelfServiceProfileResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetSelfServiceProfileResponseContent
            func update(id: String, _ request: Auth0Contracts4.SelfServiceProfiles.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateSelfServiceProfileResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func ssoTicketId(
                id: String,
                _ headers: Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketIdHeaders,
                _ request: Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketId
            ) async throws(Auth0.Failure) -> Auth0.CreateSelfServiceProfileSsoTicketResponseContent
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles: HTTP.Interface {}

extension Auth0Contracts4.SelfServiceProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/self-service-profiles"
        HTTP.Query.form(Auth0Contracts4.SelfServiceProfiles.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/self-service-profiles"
        HTTP.Body.json(Auth0Contracts4.SelfServiceProfiles.Request.Create.self)
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/self-service-profiles"
        \.id
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/self-service-profiles"
        \.id
        HTTP.Body.json(Auth0Contracts4.SelfServiceProfiles.Request.Update.self)
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/self-service-profiles"
        \.id
    }
}

extension Auth0Contracts4.SelfServiceProfiles.SsoTicketId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/self-service-profiles"
        \.id
        "sso-ticket"
        HTTP.Header.record(Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketIdHeaders.self)
        HTTP.Body.json(Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketId.self)
    }
}

extension Auth0Contracts4.SelfServiceProfiles {
    public enum Request {}
}

extension Auth0Contracts4.SelfServiceProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var branding: Auth0.SelfServiceProfileBrandingProperties?
        public var allowedStrategies: [Auth0Contracts4.SelfServiceProfiles.Request.Create.AllowedStrategies]?
        public var userAttributes: [Auth0.SelfServiceProfileUserAttribute]?
        public var userAttributeProfileId: String?

        public init(
            name: String,
            description: String? = nil,
            branding: Auth0.SelfServiceProfileBrandingProperties? = nil,
            allowedStrategies: [Auth0Contracts4.SelfServiceProfiles.Request.Create.AllowedStrategies]? = nil,
            userAttributes: [Auth0.SelfServiceProfileUserAttribute]? = nil,
            userAttributeProfileId: String? = nil
        ) {
            self.name = name
            self.description = description
            self.branding = branding
            self.allowedStrategies = allowedStrategies
            self.userAttributes = userAttributes
            self.userAttributeProfileId = userAttributeProfileId
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var branding: Auth0.SelfServiceProfileBrandingProperties?
        public var allowedStrategies: [Auth0Contracts4.SelfServiceProfiles.Request.Update.AllowedStrategies]?
        public var userAttributes: [Auth0.SelfServiceProfileUserAttribute]?
        public var userAttributeProfileId: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            branding: Auth0.SelfServiceProfileBrandingProperties? = nil,
            allowedStrategies: [Auth0Contracts4.SelfServiceProfiles.Request.Update.AllowedStrategies]? = nil,
            userAttributes: [Auth0.SelfServiceProfileUserAttribute]? = nil,
            userAttributeProfileId: String? = nil
        ) {
            self.name = name
            self.description = description
            self.branding = branding
            self.allowedStrategies = allowedStrategies
            self.userAttributes = userAttributes
            self.userAttributeProfileId = userAttributeProfileId
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Request {
    public struct SsoTicketIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoTicketId: Hashable, Sendable, JSON.Coded {
        public var connectionId: String?
        public var connectionConfig: Auth0.SelfServiceProfileSsoTicketConnectionConfig?
        public var enabledClients: [String]?
        public var enabledOrganizations: [Auth0.SelfServiceProfileSsoTicketEnabledOrganization]?
        public var ttlSec: Int64?
        public var domainAliasesConfig: Auth0.SelfServiceProfileSsoTicketDomainAliasesConfig?
        public var provisioningConfig: Auth0.SelfServiceProfileSsoTicketProvisioningConfig?
        public var useForOrganizationDiscovery: Bool?
        public var thirdPartyClientAccessConfig: Auth0.ThirdPartyClientAccessConfig?
        public var enabledFeatures: Auth0.SelfServiceProfileSsoTicketEnabledFeatures?

        public init(
            connectionId: String? = nil,
            connectionConfig: Auth0.SelfServiceProfileSsoTicketConnectionConfig? = nil,
            enabledClients: [String]? = nil,
            enabledOrganizations: [Auth0.SelfServiceProfileSsoTicketEnabledOrganization]? = nil,
            ttlSec: Int64? = nil,
            domainAliasesConfig: Auth0.SelfServiceProfileSsoTicketDomainAliasesConfig? = nil,
            provisioningConfig: Auth0.SelfServiceProfileSsoTicketProvisioningConfig? = nil,
            useForOrganizationDiscovery: Bool? = nil,
            thirdPartyClientAccessConfig: Auth0.ThirdPartyClientAccessConfig? = nil,
            enabledFeatures: Auth0.SelfServiceProfileSsoTicketEnabledFeatures? = nil
        ) {
            self.connectionId = connectionId
            self.connectionConfig = connectionConfig
            self.enabledClients = enabledClients
            self.enabledOrganizations = enabledOrganizations
            self.ttlSec = ttlSec
            self.domainAliasesConfig = domainAliasesConfig
            self.provisioningConfig = provisioningConfig
            self.useForOrganizationDiscovery = useForOrganizationDiscovery
            self.thirdPartyClientAccessConfig = thirdPartyClientAccessConfig
            self.enabledFeatures = enabledFeatures
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.Request.Create.AllowedStrategies {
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

extension Auth0Contracts4.SelfServiceProfiles.Request.Create {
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

extension Auth0Contracts4.SelfServiceProfiles.Request.Update.AllowedStrategies {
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

extension Auth0Contracts4.SelfServiceProfiles.Request.Update {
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

extension Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketIdHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts4.SelfServiceProfiles.Request.SsoTicketIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}
