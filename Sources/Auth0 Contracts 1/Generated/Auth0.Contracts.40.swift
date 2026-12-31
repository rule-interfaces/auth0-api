public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var cimd: Auth0Contracts1.Clients.Cimd { get }
            var search: Auth0Contracts1.Clients.Search { get }
            var credentials: Auth0Contracts1.Clients.Credentials { get }
            var connections: Auth0Contracts1.Clients.Connections { get }
            func list(_ query: Auth0Contracts1.Clients.Request.ListQuery) async throws(Auth0.Failure) -> Auth0Contracts1.Clients.Reply.List
            func create(_ request: Auth0Contracts1.Clients.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateClientResponseContent
            func get(id: String, _ query: Auth0Contracts1.Clients.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetClientResponseContent
            func update(id: String, _ request: Auth0Contracts1.Clients.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateClientResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func rotateSecret(id: String) async throws(Auth0.Failure) -> Auth0.RotateClientSecretResponseContent
        }
    }
}

extension Auth0Contracts1.Clients: HTTP.Interface {}

extension Auth0Contracts1.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/clients"
        HTTP.Query.form(Auth0Contracts1.Clients.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Clients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/clients"
        HTTP.Body.json(Auth0Contracts1.Clients.Request.Create.self)
    }
}

extension Auth0Contracts1.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/clients/search")
        "api/v2/clients"
        \.id
        HTTP.Query.form(Auth0Contracts1.Clients.Request.GetQuery.self)
    }
}

extension Auth0Contracts1.Clients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/clients"
        \.id
        HTTP.Body.json(Auth0Contracts1.Clients.Request.Update.self)
    }
}

extension Auth0Contracts1.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/clients"
        \.id
    }
}

extension Auth0Contracts1.Clients.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/clients"
        \.id
        "rotate-secret"
    }
}

extension Auth0Contracts1.Clients {
    public enum Request {}
}

extension Auth0Contracts1.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?
        public var isGlobal: Bool?
        public var isFirstParty: Bool?
        public var appType: String?
        public var externalClientId: String?
        public var q: String?

        public init(
            fields: String? = nil,
            includeFields: Bool? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeTotals: Bool? = nil,
            from: String? = nil,
            take: Int64? = nil,
            isGlobal: Bool? = nil,
            isFirstParty: Bool? = nil,
            appType: String? = nil,
            externalClientId: String? = nil,
            q: String? = nil
        ) {
            self.fields = fields
            self.includeFields = includeFields
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
            self.isGlobal = isGlobal
            self.isFirstParty = isFirstParty
            self.appType = appType
            self.externalClientId = externalClientId
            self.q = q
        }
    }
}

extension Auth0Contracts1.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var logoUri: String?
        public var callbacks: [String]?
        public var oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings?
        public var oidcBackchannelLogout: Auth0.ClientOIDCBackchannelLogoutSettings?
        public var sessionTransfer: Auth0.ClientSessionTransferConfiguration?
        public var allowedOrigins: [String]?
        public var webOrigins: [String]?
        public var clientAliases: [String]?
        public var allowedClients: [String]?
        public var allowedLogoutUrls: [String]?
        public var grantTypes: [String]?
        public var tokenEndpointAuthMethod: Auth0Contracts1.Clients.Request.Create.TokenEndpointAuthMethod?
        public var isTokenEndpointIpHeaderTrusted: Bool?
        public var appType: Auth0Contracts1.Clients.Request.Create.AppType?
        public var isFirstParty: Bool?
        public var oidcConformant: Bool?
        public var jwtConfiguration: Auth0.ClientJwtConfiguration?
        public var encryptionKey: Auth0.ClientEncryptionKey?
        public var sso: Bool?
        public var crossOriginAuthentication: Bool?
        public var crossOriginLoc: String?
        public var ssoDisabled: Bool?
        public var customLoginPageOn: Bool?
        public var customLoginPage: String?
        public var customLoginPagePreview: String?
        public var formTemplate: String?
        public var addons: Auth0.ClientAddons?
        public var clientMetadata: JSON?
        public var mobile: Auth0.ClientMobile?
        public var initiateLoginUri: String?
        public var nativeSocialLogin: Auth0.NativeSocialLogin?
        public var fedcmLogin: Auth0.FedCMLogin?
        public var refreshToken: Auth0.ClientRefreshTokenConfiguration?
        public var defaultOrganization: Auth0.ClientDefaultOrganization?
        public var organizationUsage: Auth0Contracts1.Clients.Request.Create.OrganizationUsage?
        public var organizationRequireBehavior: Auth0Contracts1.Clients.Request.Create.OrganizationRequireBehavior?
        public var organizationDiscoveryMethods: [Auth0Contracts1.Clients.Request.Create.OrganizationDiscoveryMethods]?
        public var clientAuthenticationMethods: Auth0.ClientCreateAuthenticationMethod?
        public var requirePushedAuthorizationRequests: Bool?
        public var requireProofOfPossession: Bool?
        public var signedRequestObject: Auth0.ClientSignedRequestObjectWithPublicKey?
        public var tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithPublicKey?
        public var complianceLevel: Auth0Contracts1.Clients.Request.Create.ComplianceLevel?
        public var skipNonVerifiableCallbackUriConfirmationPrompt: Bool?
        public var tokenExchange: Auth0.ClientTokenExchangeConfiguration?
        public var parRequestExpiry: Int64?
        public var tokenQuota: Auth0.CreateTokenQuota?
        public var resourceServerIdentifier: String?
        public var identityAssertionAuthorizationGrant: Auth0.CreateIdentityAssertionAuthorizationGrant?
        public var anonymousSessions: Auth0.CreateAnonymousSessions?
        public var enforceAnonSessionTransferNetworkBinding: Auth0Contracts1.Clients.Request.Create.EnforceAnonSessionTransferNetworkBinding?
        public var thirdPartySecurityMode: Auth0Contracts1.Clients.Request.Create.ThirdPartySecurityMode?
        public var redirectionPolicy: Auth0Contracts1.Clients.Request.Create.RedirectionPolicy?
        public var expressConfiguration: Auth0.ExpressConfiguration?
        public var b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration?
        public var myOrganizationConfiguration: Auth0.ClientMyOrganizationPostConfiguration?
        public var asyncApprovalNotificationChannels: [Auth0Contracts1.Clients.Request.Create.AsyncApprovalNotificationChannels]?
        public var oidcSupport: Auth0.ClientOidcSupportPost?

        @inline(never)
        public init(
            name: String,
            description: String? = nil,
            logoUri: String? = nil,
            callbacks: [String]? = nil,
            oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
            oidcBackchannelLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
            sessionTransfer: Auth0.ClientSessionTransferConfiguration? = nil,
            allowedOrigins: [String]? = nil,
            webOrigins: [String]? = nil,
            clientAliases: [String]? = nil,
            allowedClients: [String]? = nil,
            allowedLogoutUrls: [String]? = nil,
            grantTypes: [String]? = nil,
            tokenEndpointAuthMethod: Auth0Contracts1.Clients.Request.Create.TokenEndpointAuthMethod? = nil,
            isTokenEndpointIpHeaderTrusted: Bool? = nil,
            appType: Auth0Contracts1.Clients.Request.Create.AppType? = nil,
            isFirstParty: Bool? = nil,
            oidcConformant: Bool? = nil,
            jwtConfiguration: Auth0.ClientJwtConfiguration? = nil,
            encryptionKey: Auth0.ClientEncryptionKey? = nil,
            sso: Bool? = nil,
            crossOriginAuthentication: Bool? = nil,
            crossOriginLoc: String? = nil,
            ssoDisabled: Bool? = nil,
            customLoginPageOn: Bool? = nil,
            customLoginPage: String? = nil,
            customLoginPagePreview: String? = nil,
            formTemplate: String? = nil,
            addons: Auth0.ClientAddons? = nil,
            clientMetadata: JSON? = nil,
            mobile: Auth0.ClientMobile? = nil,
            initiateLoginUri: String? = nil,
            nativeSocialLogin: Auth0.NativeSocialLogin? = nil,
            fedcmLogin: Auth0.FedCMLogin? = nil,
            refreshToken: Auth0.ClientRefreshTokenConfiguration? = nil,
            defaultOrganization: Auth0.ClientDefaultOrganization? = nil,
            organizationUsage: Auth0Contracts1.Clients.Request.Create.OrganizationUsage? = nil,
            organizationRequireBehavior: Auth0Contracts1.Clients.Request.Create.OrganizationRequireBehavior? = nil,
            organizationDiscoveryMethods: [Auth0Contracts1.Clients.Request.Create.OrganizationDiscoveryMethods]? = nil,
            clientAuthenticationMethods: Auth0.ClientCreateAuthenticationMethod? = nil,
            requirePushedAuthorizationRequests: Bool? = nil,
            requireProofOfPossession: Bool? = nil,
            signedRequestObject: Auth0.ClientSignedRequestObjectWithPublicKey? = nil,
            tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithPublicKey? = nil,
            complianceLevel: Auth0Contracts1.Clients.Request.Create.ComplianceLevel? = nil,
            skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
            tokenExchange: Auth0.ClientTokenExchangeConfiguration? = nil,
            parRequestExpiry: Int64? = nil,
            tokenQuota: Auth0.CreateTokenQuota? = nil,
            resourceServerIdentifier: String? = nil,
            identityAssertionAuthorizationGrant: Auth0.CreateIdentityAssertionAuthorizationGrant? = nil,
            anonymousSessions: Auth0.CreateAnonymousSessions? = nil,
            enforceAnonSessionTransferNetworkBinding: Auth0Contracts1.Clients.Request.Create.EnforceAnonSessionTransferNetworkBinding? = nil,
            thirdPartySecurityMode: Auth0Contracts1.Clients.Request.Create.ThirdPartySecurityMode? = nil,
            redirectionPolicy: Auth0Contracts1.Clients.Request.Create.RedirectionPolicy? = nil,
            expressConfiguration: Auth0.ExpressConfiguration? = nil,
            b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration? = nil,
            myOrganizationConfiguration: Auth0.ClientMyOrganizationPostConfiguration? = nil,
            asyncApprovalNotificationChannels: [Auth0Contracts1.Clients.Request.Create.AsyncApprovalNotificationChannels]? = nil,
            oidcSupport: Auth0.ClientOidcSupportPost? = nil
        ) {
            self.name = name
            self.description = description
            self.logoUri = logoUri
            self.callbacks = callbacks
            self.oidcLogout = oidcLogout
            self.oidcBackchannelLogout = oidcBackchannelLogout
            self.sessionTransfer = sessionTransfer
            self.allowedOrigins = allowedOrigins
            self.webOrigins = webOrigins
            self.clientAliases = clientAliases
            self.allowedClients = allowedClients
            self.allowedLogoutUrls = allowedLogoutUrls
            self.grantTypes = grantTypes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.isTokenEndpointIpHeaderTrusted = isTokenEndpointIpHeaderTrusted
            self.appType = appType
            self.isFirstParty = isFirstParty
            self.oidcConformant = oidcConformant
            self.jwtConfiguration = jwtConfiguration
            self.encryptionKey = encryptionKey
            self.sso = sso
            self.crossOriginAuthentication = crossOriginAuthentication
            self.crossOriginLoc = crossOriginLoc
            self.ssoDisabled = ssoDisabled
            self.customLoginPageOn = customLoginPageOn
            self.customLoginPage = customLoginPage
            self.customLoginPagePreview = customLoginPagePreview
            self.formTemplate = formTemplate
            self.addons = addons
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
            self.resourceServerIdentifier = resourceServerIdentifier
            self.identityAssertionAuthorizationGrant = identityAssertionAuthorizationGrant
            self.anonymousSessions = anonymousSessions
            self.enforceAnonSessionTransferNetworkBinding = enforceAnonSessionTransferNetworkBinding
            self.thirdPartySecurityMode = thirdPartySecurityMode
            self.redirectionPolicy = redirectionPolicy
            self.expressConfiguration = expressConfiguration
            self.b2bIntegrationConfiguration = b2bIntegrationConfiguration
            self.myOrganizationConfiguration = myOrganizationConfiguration
            self.asyncApprovalNotificationChannels = asyncApprovalNotificationChannels
            self.oidcSupport = oidcSupport
        }
    }
}

extension Auth0Contracts1.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?

        public init(fields: String? = nil, includeFields: Bool? = nil) {
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts1.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var clientSecret: String?
        public var logoUri: String?
        public var callbacks: [String]?
        public var oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings?
        public var oidcBackchannelLogout: Auth0.ClientOIDCBackchannelLogoutSettings?
        public var sessionTransfer: Auth0.ClientSessionTransferConfiguration?
        public var allowedOrigins: [String]?
        public var webOrigins: [String]?
        public var grantTypes: [String]?
        public var clientAliases: [String]?
        public var allowedClients: [String]?
        public var allowedLogoutUrls: [String]?
        public var jwtConfiguration: Auth0.ClientJwtConfiguration?
        public var encryptionKey: Auth0.ClientEncryptionKey?
        public var sso: Bool?
        public var crossOriginAuthentication: Bool?
        public var crossOriginLoc: String?
        public var ssoDisabled: Bool?
        public var customLoginPageOn: Bool?
        public var tokenEndpointAuthMethod: Auth0Contracts1.Clients.Request.Update.TokenEndpointAuthMethod?
        public var isTokenEndpointIpHeaderTrusted: Bool?
        public var appType: Auth0Contracts1.Clients.Request.Update.AppType?
        public var isFirstParty: Bool?
        public var oidcConformant: Bool?
        public var customLoginPage: String?
        public var customLoginPagePreview: String?
        public var tokenQuota: Auth0.UpdateTokenQuota?
        public var identityAssertionAuthorizationGrant: Auth0.UpdateIdentityAssertionAuthorizationGrant?
        public var anonymousSessions: Auth0.UpdateAnonymousSessions?
        public var enforceAnonSessionTransferNetworkBinding: Auth0Contracts1.Clients.Request.Update.EnforceAnonSessionTransferNetworkBinding?
        public var formTemplate: String?
        public var addons: Auth0.ClientAddons?
        public var clientMetadata: JSON?
        public var mobile: Auth0.ClientMobile?
        public var initiateLoginUri: String?
        public var nativeSocialLogin: Auth0.NativeSocialLoginPatch?
        public var fedcmLogin: Auth0.FedCMLoginPatch?
        public var refreshToken: Auth0.ClientRefreshTokenConfiguration?
        public var defaultOrganization: Auth0.ClientDefaultOrganization?
        public var organizationUsage: Auth0Contracts1.Clients.Request.Update.OrganizationUsage?
        public var organizationRequireBehavior: Auth0Contracts1.Clients.Request.Update.OrganizationRequireBehavior?
        public var organizationDiscoveryMethods: [Auth0Contracts1.Clients.Request.Update.OrganizationDiscoveryMethods]?
        public var clientAuthenticationMethods: Auth0.ClientAuthenticationMethod?
        public var requirePushedAuthorizationRequests: Bool?
        public var requireProofOfPossession: Bool?
        public var signedRequestObject: Auth0.ClientSignedRequestObjectWithCredentialId?
        public var tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithCredentialId?
        public var complianceLevel: Auth0Contracts1.Clients.Request.Update.ComplianceLevel?
        public var skipNonVerifiableCallbackUriConfirmationPrompt: Bool?
        public var tokenExchange: Auth0.ClientTokenExchangeConfigurationOrNull?
        public var parRequestExpiry: Int64?
        public var expressConfiguration: Auth0.ExpressConfigurationOrNull?
        public var b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration?
        public var myOrganizationConfiguration: Auth0.ClientMyOrganizationPatchConfiguration?
        public var asyncApprovalNotificationChannels: [Auth0Contracts1.Clients.Request.Update.AsyncApprovalNotificationChannels]?
        public var thirdPartySecurityMode: Auth0Contracts1.Clients.Request.Update.ThirdPartySecurityMode?
        public var redirectionPolicy: Auth0Contracts1.Clients.Request.Update.RedirectionPolicy?
        public var oidcSupport: Auth0.ClientOidcSupportPatch?

        @inline(never)
        public init(
            name: String? = nil,
            description: String? = nil,
            clientSecret: String? = nil,
            logoUri: String? = nil,
            callbacks: [String]? = nil,
            oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
            oidcBackchannelLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
            sessionTransfer: Auth0.ClientSessionTransferConfiguration? = nil,
            allowedOrigins: [String]? = nil,
            webOrigins: [String]? = nil,
            grantTypes: [String]? = nil,
            clientAliases: [String]? = nil,
            allowedClients: [String]? = nil,
            allowedLogoutUrls: [String]? = nil,
            jwtConfiguration: Auth0.ClientJwtConfiguration? = nil,
            encryptionKey: Auth0.ClientEncryptionKey? = nil,
            sso: Bool? = nil,
            crossOriginAuthentication: Bool? = nil,
            crossOriginLoc: String? = nil,
            ssoDisabled: Bool? = nil,
            customLoginPageOn: Bool? = nil,
            tokenEndpointAuthMethod: Auth0Contracts1.Clients.Request.Update.TokenEndpointAuthMethod? = nil,
            isTokenEndpointIpHeaderTrusted: Bool? = nil,
            appType: Auth0Contracts1.Clients.Request.Update.AppType? = nil,
            isFirstParty: Bool? = nil,
            oidcConformant: Bool? = nil,
            customLoginPage: String? = nil,
            customLoginPagePreview: String? = nil,
            tokenQuota: Auth0.UpdateTokenQuota? = nil,
            identityAssertionAuthorizationGrant: Auth0.UpdateIdentityAssertionAuthorizationGrant? = nil,
            anonymousSessions: Auth0.UpdateAnonymousSessions? = nil,
            enforceAnonSessionTransferNetworkBinding: Auth0Contracts1.Clients.Request.Update.EnforceAnonSessionTransferNetworkBinding? = nil,
            formTemplate: String? = nil,
            addons: Auth0.ClientAddons? = nil,
            clientMetadata: JSON? = nil,
            mobile: Auth0.ClientMobile? = nil,
            initiateLoginUri: String? = nil,
            nativeSocialLogin: Auth0.NativeSocialLoginPatch? = nil,
            fedcmLogin: Auth0.FedCMLoginPatch? = nil,
            refreshToken: Auth0.ClientRefreshTokenConfiguration? = nil,
            defaultOrganization: Auth0.ClientDefaultOrganization? = nil,
            organizationUsage: Auth0Contracts1.Clients.Request.Update.OrganizationUsage? = nil,
            organizationRequireBehavior: Auth0Contracts1.Clients.Request.Update.OrganizationRequireBehavior? = nil,
            organizationDiscoveryMethods: [Auth0Contracts1.Clients.Request.Update.OrganizationDiscoveryMethods]? = nil,
            clientAuthenticationMethods: Auth0.ClientAuthenticationMethod? = nil,
            requirePushedAuthorizationRequests: Bool? = nil,
            requireProofOfPossession: Bool? = nil,
            signedRequestObject: Auth0.ClientSignedRequestObjectWithCredentialId? = nil,
            tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithCredentialId? = nil,
            complianceLevel: Auth0Contracts1.Clients.Request.Update.ComplianceLevel? = nil,
            skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
            tokenExchange: Auth0.ClientTokenExchangeConfigurationOrNull? = nil,
            parRequestExpiry: Int64? = nil,
            expressConfiguration: Auth0.ExpressConfigurationOrNull? = nil,
            b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration? = nil,
            myOrganizationConfiguration: Auth0.ClientMyOrganizationPatchConfiguration? = nil,
            asyncApprovalNotificationChannels: [Auth0Contracts1.Clients.Request.Update.AsyncApprovalNotificationChannels]? = nil,
            thirdPartySecurityMode: Auth0Contracts1.Clients.Request.Update.ThirdPartySecurityMode? = nil,
            redirectionPolicy: Auth0Contracts1.Clients.Request.Update.RedirectionPolicy? = nil,
            oidcSupport: Auth0.ClientOidcSupportPatch? = nil
        ) {
            self.name = name
            self.description = description
            self.clientSecret = clientSecret
            self.logoUri = logoUri
            self.callbacks = callbacks
            self.oidcLogout = oidcLogout
            self.oidcBackchannelLogout = oidcBackchannelLogout
            self.sessionTransfer = sessionTransfer
            self.allowedOrigins = allowedOrigins
            self.webOrigins = webOrigins
            self.grantTypes = grantTypes
            self.clientAliases = clientAliases
            self.allowedClients = allowedClients
            self.allowedLogoutUrls = allowedLogoutUrls
            self.jwtConfiguration = jwtConfiguration
            self.encryptionKey = encryptionKey
            self.sso = sso
            self.crossOriginAuthentication = crossOriginAuthentication
            self.crossOriginLoc = crossOriginLoc
            self.ssoDisabled = ssoDisabled
            self.customLoginPageOn = customLoginPageOn
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.isTokenEndpointIpHeaderTrusted = isTokenEndpointIpHeaderTrusted
            self.appType = appType
            self.isFirstParty = isFirstParty
            self.oidcConformant = oidcConformant
            self.customLoginPage = customLoginPage
            self.customLoginPagePreview = customLoginPagePreview
            self.tokenQuota = tokenQuota
            self.identityAssertionAuthorizationGrant = identityAssertionAuthorizationGrant
            self.anonymousSessions = anonymousSessions
            self.enforceAnonSessionTransferNetworkBinding = enforceAnonSessionTransferNetworkBinding
            self.formTemplate = formTemplate
            self.addons = addons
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
            self.expressConfiguration = expressConfiguration
            self.b2bIntegrationConfiguration = b2bIntegrationConfiguration
            self.myOrganizationConfiguration = myOrganizationConfiguration
            self.asyncApprovalNotificationChannels = asyncApprovalNotificationChannels
            self.thirdPartySecurityMode = thirdPartySecurityMode
            self.redirectionPolicy = redirectionPolicy
            self.oidcSupport = oidcSupport
        }
    }
}

extension Auth0Contracts1.Clients {
    public enum Reply {}
}

extension Auth0Contracts1.Clients.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Client])
        indirect case listClientsOffsetPaginatedResponseContent(Auth0.ListClientsOffsetPaginatedResponseContent)
        indirect case listClientsPaginatedResponseContent(Auth0.ListClientsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0Contracts1.Clients.Reply.List {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Client.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listClientsOffsetPaginatedResponseContent(try Auth0.ListClientsOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listClientsPaginatedResponseContent(try Auth0.ListClientsPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Client.coder).json(value)
                case .listClientsOffsetPaginatedResponseContent(let value): try Auth0.ListClientsOffsetPaginatedResponseContent.coder.json(value)
                case .listClientsPaginatedResponseContent(let value): try Auth0.ListClientsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0Contracts1.Clients.Request.Create.TokenEndpointAuthMethod {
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

extension Auth0Contracts1.Clients.Request.Create.AppType {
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

extension Auth0Contracts1.Clients.Request.Create.OrganizationUsage {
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

extension Auth0Contracts1.Clients.Request.Create.OrganizationRequireBehavior {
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

extension Auth0Contracts1.Clients.Request.Create.OrganizationDiscoveryMethods {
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

extension Auth0Contracts1.Clients.Request.Create.ComplianceLevel {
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

extension Auth0Contracts1.Clients.Request.Create.EnforceAnonSessionTransferNetworkBinding {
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

extension Auth0Contracts1.Clients.Request.Create.ThirdPartySecurityMode {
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

extension Auth0Contracts1.Clients.Request.Create.RedirectionPolicy {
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

extension Auth0Contracts1.Clients.Request.Create.AsyncApprovalNotificationChannels {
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

extension Auth0Contracts1.Clients.Request.Create {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretPost
        case clientSecretBasic
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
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

extension Auth0Contracts1.Clients.Request.Create {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum OrganizationRequireBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPrompt
        case preLoginPrompt
        case postLoginPrompt
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum OrganizationDiscoveryMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case organizationName
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum ComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fapi1AdvPkjPar
        case fapi1AdvMtlsPar
        case fapi2SpPkjMtls
        case fapi2SpMtlsMtls
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum EnforceAnonSessionTransferNetworkBinding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case asn
        case none
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum ThirdPartySecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case permissive
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum RedirectionPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAlways
        case openRedirectProtection
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Create {
    public enum AsyncApprovalNotificationChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guardianPush
        case email
        case myAccount
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update.TokenEndpointAuthMethod {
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

extension Auth0Contracts1.Clients.Request.Update.AppType {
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

extension Auth0Contracts1.Clients.Request.Update.EnforceAnonSessionTransferNetworkBinding {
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

extension Auth0Contracts1.Clients.Request.Update.OrganizationUsage {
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

extension Auth0Contracts1.Clients.Request.Update.OrganizationRequireBehavior {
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

extension Auth0Contracts1.Clients.Request.Update.OrganizationDiscoveryMethods {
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

extension Auth0Contracts1.Clients.Request.Update.ComplianceLevel {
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

extension Auth0Contracts1.Clients.Request.Update.AsyncApprovalNotificationChannels {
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

extension Auth0Contracts1.Clients.Request.Update.ThirdPartySecurityMode {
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

extension Auth0Contracts1.Clients.Request.Update.RedirectionPolicy {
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

extension Auth0Contracts1.Clients.Request.Update {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretPost
        case clientSecretBasic
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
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

extension Auth0Contracts1.Clients.Request.Update {
    public enum EnforceAnonSessionTransferNetworkBinding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case asn
        case none
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum OrganizationRequireBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPrompt
        case preLoginPrompt
        case postLoginPrompt
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum OrganizationDiscoveryMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case organizationName
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum ComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fapi1AdvPkjPar
        case fapi1AdvMtlsPar
        case fapi2SpPkjMtls
        case fapi2SpMtlsMtls
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum AsyncApprovalNotificationChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guardianPush
        case email
        case myAccount
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum ThirdPartySecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case permissive
        case other(String)
    }
}

extension Auth0Contracts1.Clients.Request.Update {
    public enum RedirectionPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAlways
        case openRedirectProtection
        case other(String)
    }
}
