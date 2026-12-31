public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateClientSecretResponseContent: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: String?
        public var name: String?
        public var description: String?
        public var global: Bool?
        public var clientSecret: String?
        public var appType: Auth0.RotateClientSecretResponseContent.AppType?
        public var logoUri: String?
        public var isFirstParty: Bool?
        public var oidcConformant: Bool?
        public var callbacks: [String]?
        public var allowedOrigins: [String]?
        public var webOrigins: [String]?
        public var clientAliases: [String]?
        public var allowedClients: [String]?
        public var allowedLogoutUrls: [String]?
        public var sessionTransfer: Auth0.ClientSessionTransferConfiguration?
        public var oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings?
        public var grantTypes: [String]?
        public var jwtConfiguration: Auth0.ClientJwtConfiguration?
        public var signingKeys: [Auth0.ClientSigningKey]?
        public var encryptionKey: Auth0.ClientEncryptionKey?
        public var sso: Bool?
        public var ssoDisabled: Bool?
        public var crossOriginAuthentication: Bool?
        public var crossOriginLoc: String?
        public var customLoginPageOn: Bool?
        public var customLoginPage: String?
        public var customLoginPagePreview: String?
        public var formTemplate: String?
        public var addons: Auth0.ClientAddons?
        public var tokenEndpointAuthMethod: Auth0.RotateClientSecretResponseContent.TokenEndpointAuthMethod?
        public var isTokenEndpointIpHeaderTrusted: Bool?
        public var clientMetadata: JSON?
        public var mobile: Auth0.ClientMobile?
        public var initiateLoginUri: String?
        public var nativeSocialLogin: Auth0.NativeSocialLogin?
        public var fedcmLogin: Auth0.FedCMLogin?
        public var refreshToken: Auth0.ClientRefreshTokenConfiguration?
        public var defaultOrganization: Auth0.ClientDefaultOrganization?
        public var organizationUsage: Auth0.RotateClientSecretResponseContent.OrganizationUsage?
        public var organizationRequireBehavior: Auth0.RotateClientSecretResponseContent.OrganizationRequireBehavior?
        public var organizationDiscoveryMethods: [Auth0.RotateClientSecretResponseContent.OrganizationDiscoveryMethods]?
        public var clientAuthenticationMethods: Auth0.ClientAuthenticationMethod?
        public var requirePushedAuthorizationRequests: Bool?
        public var requireProofOfPossession: Bool?
        public var signedRequestObject: Auth0.ClientSignedRequestObjectWithCredentialId?
        public var tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithCredentialId?
        public var complianceLevel: Auth0.RotateClientSecretResponseContent.ComplianceLevel?
        public var skipNonVerifiableCallbackUriConfirmationPrompt: Bool?
        public var tokenExchange: Auth0.ClientTokenExchangeConfiguration?
        public var parRequestExpiry: Int64?
        public var tokenQuota: Auth0.TokenQuota?
        public var expressConfiguration: Auth0.ExpressConfiguration?
        public var b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration?
        public var myOrganizationConfiguration: Auth0.ClientMyOrganizationResponseConfiguration?
        public var identityAssertionAuthorizationGrant: Auth0.IdentityAssertionAuthorizationGrant?
        public var anonymousSessions: Auth0.AnonymousSessions?
        public var enforceAnonSessionTransferNetworkBinding: Auth0.RotateClientSecretResponseContent.EnforceAnonSessionTransferNetworkBinding?
        public var thirdPartySecurityMode: Auth0.RotateClientSecretResponseContent.ThirdPartySecurityMode?
        public var redirectionPolicy: Auth0.RotateClientSecretResponseContent.RedirectionPolicy?
        public var resourceServerIdentifier: String?
        public var asyncApprovalNotificationChannels: [Auth0.RotateClientSecretResponseContent.AsyncApprovalNotificationChannels]?
        public var externalMetadataType: Auth0.RotateClientSecretResponseContent.ExternalMetadataType?
        public var externalMetadataCreatedBy: Auth0.RotateClientSecretResponseContent.ExternalMetadataCreatedBy?
        public var externalClientId: String?
        public var jwksUri: String?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenant: String? = nil,
            name: String? = nil,
            description: String? = nil,
            global: Bool? = nil,
            clientSecret: String? = nil,
            appType: Auth0.RotateClientSecretResponseContent.AppType? = nil,
            logoUri: String? = nil,
            isFirstParty: Bool? = nil,
            oidcConformant: Bool? = nil,
            callbacks: [String]? = nil,
            allowedOrigins: [String]? = nil,
            webOrigins: [String]? = nil,
            clientAliases: [String]? = nil,
            allowedClients: [String]? = nil,
            allowedLogoutUrls: [String]? = nil,
            sessionTransfer: Auth0.ClientSessionTransferConfiguration? = nil,
            oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
            grantTypes: [String]? = nil,
            jwtConfiguration: Auth0.ClientJwtConfiguration? = nil,
            signingKeys: [Auth0.ClientSigningKey]? = nil,
            encryptionKey: Auth0.ClientEncryptionKey? = nil,
            sso: Bool? = nil,
            ssoDisabled: Bool? = nil,
            crossOriginAuthentication: Bool? = nil,
            crossOriginLoc: String? = nil,
            customLoginPageOn: Bool? = nil,
            customLoginPage: String? = nil,
            customLoginPagePreview: String? = nil,
            formTemplate: String? = nil,
            addons: Auth0.ClientAddons? = nil,
            tokenEndpointAuthMethod: Auth0.RotateClientSecretResponseContent.TokenEndpointAuthMethod? = nil,
            isTokenEndpointIpHeaderTrusted: Bool? = nil,
            clientMetadata: JSON? = nil,
            mobile: Auth0.ClientMobile? = nil,
            initiateLoginUri: String? = nil,
            nativeSocialLogin: Auth0.NativeSocialLogin? = nil,
            fedcmLogin: Auth0.FedCMLogin? = nil,
            refreshToken: Auth0.ClientRefreshTokenConfiguration? = nil,
            defaultOrganization: Auth0.ClientDefaultOrganization? = nil,
            organizationUsage: Auth0.RotateClientSecretResponseContent.OrganizationUsage? = nil,
            organizationRequireBehavior: Auth0.RotateClientSecretResponseContent.OrganizationRequireBehavior? = nil,
            organizationDiscoveryMethods: [Auth0.RotateClientSecretResponseContent.OrganizationDiscoveryMethods]? = nil,
            clientAuthenticationMethods: Auth0.ClientAuthenticationMethod? = nil,
            requirePushedAuthorizationRequests: Bool? = nil,
            requireProofOfPossession: Bool? = nil,
            signedRequestObject: Auth0.ClientSignedRequestObjectWithCredentialId? = nil,
            tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithCredentialId? = nil,
            complianceLevel: Auth0.RotateClientSecretResponseContent.ComplianceLevel? = nil,
            skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
            tokenExchange: Auth0.ClientTokenExchangeConfiguration? = nil,
            parRequestExpiry: Int64? = nil,
            tokenQuota: Auth0.TokenQuota? = nil,
            expressConfiguration: Auth0.ExpressConfiguration? = nil,
            b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration? = nil,
            myOrganizationConfiguration: Auth0.ClientMyOrganizationResponseConfiguration? = nil,
            identityAssertionAuthorizationGrant: Auth0.IdentityAssertionAuthorizationGrant? = nil,
            anonymousSessions: Auth0.AnonymousSessions? = nil,
            enforceAnonSessionTransferNetworkBinding: Auth0.RotateClientSecretResponseContent.EnforceAnonSessionTransferNetworkBinding? = nil,
            thirdPartySecurityMode: Auth0.RotateClientSecretResponseContent.ThirdPartySecurityMode? = nil,
            redirectionPolicy: Auth0.RotateClientSecretResponseContent.RedirectionPolicy? = nil,
            resourceServerIdentifier: String? = nil,
            asyncApprovalNotificationChannels: [Auth0.RotateClientSecretResponseContent.AsyncApprovalNotificationChannels]? = nil,
            externalMetadataType: Auth0.RotateClientSecretResponseContent.ExternalMetadataType? = nil,
            externalMetadataCreatedBy: Auth0.RotateClientSecretResponseContent.ExternalMetadataCreatedBy? = nil,
            externalClientId: String? = nil,
            jwksUri: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tenant = tenant
            self.name = name
            self.description = description
            self.global = global
            self.clientSecret = clientSecret
            self.appType = appType
            self.logoUri = logoUri
            self.isFirstParty = isFirstParty
            self.oidcConformant = oidcConformant
            self.callbacks = callbacks
            self.allowedOrigins = allowedOrigins
            self.webOrigins = webOrigins
            self.clientAliases = clientAliases
            self.allowedClients = allowedClients
            self.allowedLogoutUrls = allowedLogoutUrls
            self.sessionTransfer = sessionTransfer
            self.oidcLogout = oidcLogout
            self.grantTypes = grantTypes
            self.jwtConfiguration = jwtConfiguration
            self.signingKeys = signingKeys
            self.encryptionKey = encryptionKey
            self.sso = sso
            self.ssoDisabled = ssoDisabled
            self.crossOriginAuthentication = crossOriginAuthentication
            self.crossOriginLoc = crossOriginLoc
            self.customLoginPageOn = customLoginPageOn
            self.customLoginPage = customLoginPage
            self.customLoginPagePreview = customLoginPagePreview
            self.formTemplate = formTemplate
            self.addons = addons
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.isTokenEndpointIpHeaderTrusted = isTokenEndpointIpHeaderTrusted
            self.clientMetadata = clientMetadata
            self.mobile = mobile
            self.initiateLoginUri = initiateLoginUri
            self.nativeSocialLogin = nativeSocialLogin
            self.fedcmLogin = fedcmLogin
            self.refreshToken = refreshToken
            self.defaultOrganization = defaultOrganization
            self.organizationUsage = organizationUsage
            self.organizationRequireBehavior = organizationRequireBehavior
            self.organizationDiscoveryMethods = organizationDiscoveryMethods
            self.clientAuthenticationMethods = clientAuthenticationMethods
            self.requirePushedAuthorizationRequests = requirePushedAuthorizationRequests
            self.requireProofOfPossession = requireProofOfPossession
            self.signedRequestObject = signedRequestObject
            self.tokenVaultPrivilegedAccess = tokenVaultPrivilegedAccess
            self.complianceLevel = complianceLevel
            self.skipNonVerifiableCallbackUriConfirmationPrompt = skipNonVerifiableCallbackUriConfirmationPrompt
            self.tokenExchange = tokenExchange
            self.parRequestExpiry = parRequestExpiry
            self.tokenQuota = tokenQuota
            self.expressConfiguration = expressConfiguration
            self.b2bIntegrationConfiguration = b2bIntegrationConfiguration
            self.myOrganizationConfiguration = myOrganizationConfiguration
            self.identityAssertionAuthorizationGrant = identityAssertionAuthorizationGrant
            self.anonymousSessions = anonymousSessions
            self.enforceAnonSessionTransferNetworkBinding = enforceAnonSessionTransferNetworkBinding
            self.thirdPartySecurityMode = thirdPartySecurityMode
            self.redirectionPolicy = redirectionPolicy
            self.resourceServerIdentifier = resourceServerIdentifier
            self.asyncApprovalNotificationChannels = asyncApprovalNotificationChannels
            self.externalMetadataType = externalMetadataType
            self.externalMetadataCreatedBy = externalMetadataCreatedBy
            self.externalClientId = externalClientId
            self.jwksUri = jwksUri
            self.additional = additional
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.AppType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "native": .native
            case "spa": .spa
            case "regular_web": .regularWeb
            case "non_interactive": .nonInteractive
            case "resource_server": .resourceServer
            case "express_configuration": .expressConfiguration
            case "rms": .rms
            case "box": .box
            case "cloudbees": .cloudbees
            case "concur": .concur
            case "dropbox": .dropbox
            case "mscrm": .mscrm
            case "echosign": .echosign
            case "egnyte": .egnyte
            case "newrelic": .newrelic
            case "office365": .office365
            case "salesforce": .salesforce
            case "sentry": .sentry
            case "sharepoint": .sharepoint
            case "slack": .slack
            case "springcm": .springcm
            case "zendesk": .zendesk
            case "zoom": .zoom
            case "sso_integration": .ssoIntegration
            case "oag": .oag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .native: "native"
        case .spa: "spa"
        case .regularWeb: "regular_web"
        case .nonInteractive: "non_interactive"
        case .resourceServer: "resource_server"
        case .expressConfiguration: "express_configuration"
        case .rms: "rms"
        case .box: "box"
        case .cloudbees: "cloudbees"
        case .concur: "concur"
        case .dropbox: "dropbox"
        case .mscrm: "mscrm"
        case .echosign: "echosign"
        case .egnyte: "egnyte"
        case .newrelic: "newrelic"
        case .office365: "office365"
        case .salesforce: "salesforce"
        case .sentry: "sentry"
        case .sharepoint: "sharepoint"
        case .slack: "slack"
        case .springcm: "springcm"
        case .zendesk: "zendesk"
        case .zoom: "zoom"
        case .ssoIntegration: "sso_integration"
        case .oag: "oag"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "client_secret_post": .clientSecretPost
            case "client_secret_basic": .clientSecretBasic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .clientSecretPost: "client_secret_post"
        case .clientSecretBasic: "client_secret_basic"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.OrganizationUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "allow": .allow
            case "require": .require
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .allow: "allow"
        case .require: "require"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.OrganizationRequireBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_prompt": .noPrompt
            case "pre_login_prompt": .preLoginPrompt
            case "post_login_prompt": .postLoginPrompt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPrompt: "no_prompt"
        case .preLoginPrompt: "pre_login_prompt"
        case .postLoginPrompt: "post_login_prompt"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.OrganizationDiscoveryMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "organization_name": .organizationName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .organizationName: "organization_name"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.ComplianceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fapi1_adv_pkj_par": .fapi1AdvPkjPar
            case "fapi1_adv_mtls_par": .fapi1AdvMtlsPar
            case "fapi2_sp_pkj_mtls": .fapi2SpPkjMtls
            case "fapi2_sp_mtls_mtls": .fapi2SpMtlsMtls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fapi1AdvPkjPar: "fapi1_adv_pkj_par"
        case .fapi1AdvMtlsPar: "fapi1_adv_mtls_par"
        case .fapi2SpPkjMtls: "fapi2_sp_pkj_mtls"
        case .fapi2SpMtlsMtls: "fapi2_sp_mtls_mtls"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.EnforceAnonSessionTransferNetworkBinding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "asn": .asn
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .asn: "asn"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.ThirdPartySecurityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "permissive": .permissive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .permissive: "permissive"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.RedirectionPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow_always": .allowAlways
            case "open_redirect_protection": .openRedirectProtection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAlways: "allow_always"
        case .openRedirectProtection: "open_redirect_protection"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.AsyncApprovalNotificationChannels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "guardian-push": .guardianPush
            case "email": .email
            case "my-account": .myAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .guardianPush: "guardian-push"
        case .email: "email"
        case .myAccount: "my-account"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.ExternalMetadataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cimd": .cimd
            case "dcr": .dcr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cimd: "cimd"
        case .dcr: "dcr"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent.ExternalMetadataCreatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum AppType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case native
        case spa
        case regularWeb
        case nonInteractive
        case resourceServer
        case expressConfiguration
        case rms
        case box
        case cloudbees
        case concur
        case dropbox
        case mscrm
        case echosign
        case egnyte
        case newrelic
        case office365
        case salesforce
        case sentry
        case sharepoint
        case slack
        case springcm
        case zendesk
        case zoom
        case ssoIntegration
        case oag
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretPost
        case clientSecretBasic
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum OrganizationRequireBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPrompt
        case preLoginPrompt
        case postLoginPrompt
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum OrganizationDiscoveryMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case organizationName
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum ComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fapi1AdvPkjPar
        case fapi1AdvMtlsPar
        case fapi2SpPkjMtls
        case fapi2SpMtlsMtls
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum EnforceAnonSessionTransferNetworkBinding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case asn
        case none
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum ThirdPartySecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case permissive
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum RedirectionPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAlways
        case openRedirectProtection
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum AsyncApprovalNotificationChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guardianPush
        case email
        case myAccount
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum ExternalMetadataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cimd
        case dcr
        case other(String)
    }
}

extension Auth0.RotateClientSecretResponseContent {
    public enum ExternalMetadataCreatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case client
        case other(String)
    }
}
