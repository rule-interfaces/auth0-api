public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPropertiesOptions: Hashable, Sendable, JSON.Coded {
        public var validation: Auth0.ConnectionValidationOptions?
        public var nonPersistentAttrs: [String]?
        public var precedence: [Auth0.ConnectionPropertiesOptions.Precedence]?
        public var attributes: Auth0.ConnectionAttributes?
        public var enableScriptContext: Bool?
        @Named("enabledDatabaseCustomization")
        public var enabledDatabaseCustomization: Bool?
        public var importMode: Bool?
        public var configuration: [String: String?]?
        @Named("customScripts")
        public var customScripts: Auth0.ConnectionCustomScripts?
        public var authenticationMethods: Auth0.ConnectionAuthenticationMethods?
        public var passkeyOptions: Auth0.ConnectionPasskeyOptions?
        @Named("passwordPolicy")
        public var passwordPolicy: Auth0.ConnectionPropertiesOptions.PasswordPolicy?
        public var passwordComplexityOptions: Auth0.ConnectionPasswordComplexityOptions?
        public var passwordHistory: Auth0.ConnectionPasswordHistoryOptions?
        public var passwordNoPersonalInfo: Auth0.ConnectionPasswordNoPersonalInfoOptions?
        public var passwordDictionary: Auth0.ConnectionPasswordDictionaryOptions?
        public var apiEnableUsers: Bool?
        public var apiEnableGroups: Bool?
        public var basicProfile: Bool?
        public var extAdmin: Bool?
        public var extIsSuspended: Bool?
        public var extAgreedTerms: Bool?
        public var extGroups: Bool?
        public var extAssignedPlans: Bool?
        public var extProfile: Bool?
        public var disableSelfServiceChangePassword: Bool?
        public var upstreamParams: [String: Auth0.ConnectionUpstreamAdditionalProperties]?
        public var setUserRootAttributes: Auth0.ConnectionPropertiesOptions.SetUserRootAttributes?
        public var gatewayAuthentication: Auth0.ConnectionGatewayAuthentication?
        public var passwordOptions: Auth0.ConnectionPasswordOptions?
        public var assertionDecryptionSettings: Auth0.ConnectionAssertionDecryptionSettings?
        public var idTokenSignedResponseAlgs: [Auth0.ConnectionPropertiesOptions.IdTokenSignedResponseAlgs]?
        public var dpopSigningAlg: Auth0.ConnectionPropertiesOptions.DpopSigningAlg?
        public var enablePushedAuthorizationRequests: Bool?
        public var pushedAuthorizationRequestEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenEndpointAuthMethod: Auth0.ConnectionPropertiesOptions.TokenEndpointAuthMethod?
        public var tokenEndpointAuthSigningAlg: Auth0.ConnectionPropertiesOptions.TokenEndpointAuthSigningAlg?
        public var tokenEndpointJwtcaAudFormat: Auth0.ConnectionPropertiesOptions.TokenEndpointJwtcaAudFormat?
        public var idTokenSessionExpirySupported: Bool?
        @Named("useOauthSpecScope")
        public var useOauthSpecScope: Bool?
        public var discoveryUrl: String?
        public var oidcMetadata: Auth0.ConnectionsOIDCMetadata?
        public var thumbprints: [String]?
        public var thumbprintsSha384: [String]?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            validation: Auth0.ConnectionValidationOptions? = nil,
            nonPersistentAttrs: [String]? = nil,
            precedence: [Auth0.ConnectionPropertiesOptions.Precedence]? = nil,
            attributes: Auth0.ConnectionAttributes? = nil,
            enableScriptContext: Bool? = nil,
            enabledDatabaseCustomization: Bool? = nil,
            importMode: Bool? = nil,
            configuration: [String: String?]? = nil,
            customScripts: Auth0.ConnectionCustomScripts? = nil,
            authenticationMethods: Auth0.ConnectionAuthenticationMethods? = nil,
            passkeyOptions: Auth0.ConnectionPasskeyOptions? = nil,
            passwordPolicy: Auth0.ConnectionPropertiesOptions.PasswordPolicy? = nil,
            passwordComplexityOptions: Auth0.ConnectionPasswordComplexityOptions? = nil,
            passwordHistory: Auth0.ConnectionPasswordHistoryOptions? = nil,
            passwordNoPersonalInfo: Auth0.ConnectionPasswordNoPersonalInfoOptions? = nil,
            passwordDictionary: Auth0.ConnectionPasswordDictionaryOptions? = nil,
            apiEnableUsers: Bool? = nil,
            apiEnableGroups: Bool? = nil,
            basicProfile: Bool? = nil,
            extAdmin: Bool? = nil,
            extIsSuspended: Bool? = nil,
            extAgreedTerms: Bool? = nil,
            extGroups: Bool? = nil,
            extAssignedPlans: Bool? = nil,
            extProfile: Bool? = nil,
            disableSelfServiceChangePassword: Bool? = nil,
            upstreamParams: [String: Auth0.ConnectionUpstreamAdditionalProperties]? = nil,
            setUserRootAttributes: Auth0.ConnectionPropertiesOptions.SetUserRootAttributes? = nil,
            gatewayAuthentication: Auth0.ConnectionGatewayAuthentication? = nil,
            passwordOptions: Auth0.ConnectionPasswordOptions? = nil,
            assertionDecryptionSettings: Auth0.ConnectionAssertionDecryptionSettings? = nil,
            idTokenSignedResponseAlgs: [Auth0.ConnectionPropertiesOptions.IdTokenSignedResponseAlgs]? = nil,
            dpopSigningAlg: Auth0.ConnectionPropertiesOptions.DpopSigningAlg? = nil,
            enablePushedAuthorizationRequests: Bool? = nil,
            pushedAuthorizationRequestEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenEndpointAuthMethod: Auth0.ConnectionPropertiesOptions.TokenEndpointAuthMethod? = nil,
            tokenEndpointAuthSigningAlg: Auth0.ConnectionPropertiesOptions.TokenEndpointAuthSigningAlg? = nil,
            tokenEndpointJwtcaAudFormat: Auth0.ConnectionPropertiesOptions.TokenEndpointJwtcaAudFormat? = nil,
            idTokenSessionExpirySupported: Bool? = nil,
            useOauthSpecScope: Bool? = nil,
            discoveryUrl: String? = nil,
            oidcMetadata: Auth0.ConnectionsOIDCMetadata? = nil,
            thumbprints: [String]? = nil,
            thumbprintsSha384: [String]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.validation = validation
            self.nonPersistentAttrs = nonPersistentAttrs
            self.precedence = precedence
            self.attributes = attributes
            self.enableScriptContext = enableScriptContext
            self.enabledDatabaseCustomization = enabledDatabaseCustomization
            self.importMode = importMode
            self.configuration = configuration
            self.customScripts = customScripts
            self.authenticationMethods = authenticationMethods
            self.passkeyOptions = passkeyOptions
            self.passwordPolicy = passwordPolicy
            self.passwordComplexityOptions = passwordComplexityOptions
            self.passwordHistory = passwordHistory
            self.passwordNoPersonalInfo = passwordNoPersonalInfo
            self.passwordDictionary = passwordDictionary
            self.apiEnableUsers = apiEnableUsers
            self.apiEnableGroups = apiEnableGroups
            self.basicProfile = basicProfile
            self.extAdmin = extAdmin
            self.extIsSuspended = extIsSuspended
            self.extAgreedTerms = extAgreedTerms
            self.extGroups = extGroups
            self.extAssignedPlans = extAssignedPlans
            self.extProfile = extProfile
            self.disableSelfServiceChangePassword = disableSelfServiceChangePassword
            self.upstreamParams = upstreamParams
            self.setUserRootAttributes = setUserRootAttributes
            self.gatewayAuthentication = gatewayAuthentication
            self.passwordOptions = passwordOptions
            self.assertionDecryptionSettings = assertionDecryptionSettings
            self.idTokenSignedResponseAlgs = idTokenSignedResponseAlgs
            self.dpopSigningAlg = dpopSigningAlg
            self.enablePushedAuthorizationRequests = enablePushedAuthorizationRequests
            self.pushedAuthorizationRequestEndpoint = pushedAuthorizationRequestEndpoint
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tokenEndpointAuthSigningAlg = tokenEndpointAuthSigningAlg
            self.tokenEndpointJwtcaAudFormat = tokenEndpointJwtcaAudFormat
            self.idTokenSessionExpirySupported = idTokenSessionExpirySupported
            self.useOauthSpecScope = useOauthSpecScope
            self.discoveryUrl = discoveryUrl
            self.oidcMetadata = oidcMetadata
            self.thumbprints = thumbprints
            self.thumbprintsSha384 = thumbprintsSha384
            self.additional = additional
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.Precedence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "phone_number": .phoneNumber
            case "username": .username
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .phoneNumber: "phone_number"
        case .username: "username"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.PasswordPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "low": .low
            case "fair": .fair
            case "good": .good
            case "excellent": .excellent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .low: "low"
        case .fair: "fair"
        case .good: "good"
        case .excellent: "excellent"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.SetUserRootAttributes {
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

extension Auth0.ConnectionPropertiesOptions.IdTokenSignedResponseAlgs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "PS256": .ps256
            case "PS384": .ps384
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.DpopSigningAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "Ed25519": .ed25519
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ed25519: "Ed25519"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret_post": .clientSecretPost
            case "private_key_jwt": .privateKeyJwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretPost: "client_secret_post"
        case .privateKeyJwt: "private_key_jwt"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.TokenEndpointAuthSigningAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "PS256": .ps256
            case "PS384": .ps384
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions.TokenEndpointJwtcaAudFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "issuer": .issuer
            case "token_endpoint": .tokenEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issuer: "issuer"
        case .tokenEndpoint: "token_endpoint"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum Precedence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phoneNumber
        case username
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum PasswordPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case fair
        case good
        case excellent
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum IdTokenSignedResponseAlgs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case ps256
        case ps384
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum DpopSigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ed25519
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretPost
        case privateKeyJwt
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum TokenEndpointAuthSigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case ps256
        case ps384
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension Auth0.ConnectionPropertiesOptions {
    public enum TokenEndpointJwtcaAudFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issuer
        case tokenEndpoint
        case other(String)
    }
}
