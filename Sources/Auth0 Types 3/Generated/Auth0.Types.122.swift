public import Auth0_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionDeletedPreviousObject0Options: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var authorizationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var connectionSettings: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsConnectionSettings?
        public var domainAliases: [String]?
        public var dpopSigningAlg: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.DpopSigningAlg?
        public var federatedConnectionsAccessTokens: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsFederatedConnectionsAccessTokens?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var idTokenSessionExpirySupported: Bool?
        public var idTokenSignedResponseAlgs: [Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.IdTokenSignedResponseAlgs]?
        public var issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nonPersistentAttrs: [String]?
        public var oidcMetadata: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsOidcMetadata?
        public var schemaVersion: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.SchemaVersion?
        public var scope: String?
        public var sendBackChannelNonce: Bool?
        public var setUserRootAttributes: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.SetUserRootAttributes?
        public var tenantDomain: String?
        public var tokenEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenEndpointAuthMethod: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointAuthMethod?
        public var tokenEndpointAuthSigningAlg: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointAuthSigningAlg?
        public var tokenEndpointJwtcaAudFormat: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointJwtcaAudFormat?
        public var upstreamParams: JSON?
        @Named("useOauthSpecScope")
        public var useOauthSpecScope: Bool?
        public var userinfoEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var attributeMap: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsAttributeMap?
        public var discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TypeValue?

        @inline(never)
        public init(
            clientId: String,
            authorizationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            connectionSettings: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsConnectionSettings? = nil,
            domainAliases: [String]? = nil,
            dpopSigningAlg: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.DpopSigningAlg? = nil,
            federatedConnectionsAccessTokens: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsFederatedConnectionsAccessTokens? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            idTokenSessionExpirySupported: Bool? = nil,
            idTokenSignedResponseAlgs: [Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.IdTokenSignedResponseAlgs]? = nil,
            issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nonPersistentAttrs: [String]? = nil,
            oidcMetadata: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsOidcMetadata? = nil,
            schemaVersion: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.SchemaVersion? = nil,
            scope: String? = nil,
            sendBackChannelNonce: Bool? = nil,
            setUserRootAttributes: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.SetUserRootAttributes? = nil,
            tenantDomain: String? = nil,
            tokenEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenEndpointAuthMethod: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointAuthMethod? = nil,
            tokenEndpointAuthSigningAlg: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointAuthSigningAlg? = nil,
            tokenEndpointJwtcaAudFormat: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointJwtcaAudFormat? = nil,
            upstreamParams: JSON? = nil,
            useOauthSpecScope: Bool? = nil,
            userinfoEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            attributeMap: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0OptionsAttributeMap? = nil,
            discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TypeValue? = nil
        ) {
            self.clientId = clientId
            self.authorizationEndpoint = authorizationEndpoint
            self.connectionSettings = connectionSettings
            self.domainAliases = domainAliases
            self.dpopSigningAlg = dpopSigningAlg
            self.federatedConnectionsAccessTokens = federatedConnectionsAccessTokens
            self.iconUrl = iconUrl
            self.idTokenSessionExpirySupported = idTokenSessionExpirySupported
            self.idTokenSignedResponseAlgs = idTokenSignedResponseAlgs
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.nonPersistentAttrs = nonPersistentAttrs
            self.oidcMetadata = oidcMetadata
            self.schemaVersion = schemaVersion
            self.scope = scope
            self.sendBackChannelNonce = sendBackChannelNonce
            self.setUserRootAttributes = setUserRootAttributes
            self.tenantDomain = tenantDomain
            self.tokenEndpoint = tokenEndpoint
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tokenEndpointAuthSigningAlg = tokenEndpointAuthSigningAlg
            self.tokenEndpointJwtcaAudFormat = tokenEndpointJwtcaAudFormat
            self.upstreamParams = upstreamParams
            self.useOauthSpecScope = useOauthSpecScope
            self.userinfoEndpoint = userinfoEndpoint
            self.attributeMap = attributeMap
            self.discoveryUrl = discoveryUrl
            self.type = type
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.DpopSigningAlg {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.IdTokenSignedResponseAlgs {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.SchemaVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openid-1.0.0": .openidminusOne00
            case "oidc-v4": .oidcV4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openidminusOne00: "openid-1.0.0"
        case .oidcV4: "oidc-v4"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.SetUserRootAttributes {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointAuthMethod {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointAuthSigningAlg {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TokenEndpointJwtcaAudFormat {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "back_channel": .backChannel
            case "front_channel": .frontChannel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .backChannel: "back_channel"
        case .frontChannel: "front_channel"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
    public enum DpopSigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ed25519
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
    public enum SchemaVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openidminusOne00
        case oidcV4
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretPost
        case privateKeyJwt
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
    public enum TokenEndpointJwtcaAudFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issuer
        case tokenEndpoint
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0Options {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backChannel
        case frontChannel
        case other(String)
    }
}
