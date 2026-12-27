public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResourceServerResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var isSystem: Bool?
        public var identifier: String?
        public var scopes: [Auth0.ResourceServerScope]?
        public var signingAlg: Auth0.UpdateResourceServerResponseContent.SigningAlg?
        public var signingSecret: String?
        public var allowOfflineAccess: Bool?
        public var allowOnlineAccess: Bool?
        public var allowOnlineAccessWithEphemeralSessions: Bool?
        public var skipConsentForVerifiableFirstPartyClients: Bool?
        public var tokenLifetime: Int64?
        public var tokenLifetimeForWeb: Int64?
        public var enforcePolicies: Bool?
        public var tokenLifetimeForAnonymousAccessTokens: Int64?
        public var tokenDialect: Auth0.UpdateResourceServerResponseContent.TokenDialect?
        public var accessToken: Auth0.ResourceServerAccessToken?
        public var tokenEncryption: Auth0.ResourceServerTokenEncryption?
        public var consentPolicy: String?
        public var requireConsentNonRepudiation: Bool?
        public var authorizationDetails: [JSON]?
        public var proofOfPossession: Auth0.ResourceServerProofOfPossession?
        public var subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization?
        public var authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy?
        public var clientId: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            isSystem: Bool? = nil,
            identifier: String? = nil,
            scopes: [Auth0.ResourceServerScope]? = nil,
            signingAlg: Auth0.UpdateResourceServerResponseContent.SigningAlg? = nil,
            signingSecret: String? = nil,
            allowOfflineAccess: Bool? = nil,
            allowOnlineAccess: Bool? = nil,
            allowOnlineAccessWithEphemeralSessions: Bool? = nil,
            skipConsentForVerifiableFirstPartyClients: Bool? = nil,
            tokenLifetime: Int64? = nil,
            tokenLifetimeForWeb: Int64? = nil,
            enforcePolicies: Bool? = nil,
            tokenLifetimeForAnonymousAccessTokens: Int64? = nil,
            tokenDialect: Auth0.UpdateResourceServerResponseContent.TokenDialect? = nil,
            accessToken: Auth0.ResourceServerAccessToken? = nil,
            tokenEncryption: Auth0.ResourceServerTokenEncryption? = nil,
            consentPolicy: String? = nil,
            requireConsentNonRepudiation: Bool? = nil,
            authorizationDetails: [JSON]? = nil,
            proofOfPossession: Auth0.ResourceServerProofOfPossession? = nil,
            subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization? = nil,
            authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy? = nil,
            clientId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.isSystem = isSystem
            self.identifier = identifier
            self.scopes = scopes
            self.signingAlg = signingAlg
            self.signingSecret = signingSecret
            self.allowOfflineAccess = allowOfflineAccess
            self.allowOnlineAccess = allowOnlineAccess
            self.allowOnlineAccessWithEphemeralSessions = allowOnlineAccessWithEphemeralSessions
            self.skipConsentForVerifiableFirstPartyClients = skipConsentForVerifiableFirstPartyClients
            self.tokenLifetime = tokenLifetime
            self.tokenLifetimeForWeb = tokenLifetimeForWeb
            self.enforcePolicies = enforcePolicies
            self.tokenLifetimeForAnonymousAccessTokens = tokenLifetimeForAnonymousAccessTokens
            self.tokenDialect = tokenDialect
            self.accessToken = accessToken
            self.tokenEncryption = tokenEncryption
            self.consentPolicy = consentPolicy
            self.requireConsentNonRepudiation = requireConsentNonRepudiation
            self.authorizationDetails = authorizationDetails
            self.proofOfPossession = proofOfPossession
            self.subjectTypeAuthorization = subjectTypeAuthorization
            self.authorizationPolicy = authorizationPolicy
            self.clientId = clientId
        }
    }
}

extension Auth0.UpdateResourceServerResponseContent.SigningAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "RS256": .rs256
            case "RS512": .rs512
            case "PS256": .ps256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .rs256: "RS256"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateResourceServerResponseContent.TokenDialect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_token": .accessToken
            case "access_token_authz": .accessTokenAuthz
            case "rfc9068_profile": .rfc9068Profile
            case "rfc9068_profile_authz": .rfc9068ProfileAuthz
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessToken: "access_token"
        case .accessTokenAuthz: "access_token_authz"
        case .rfc9068Profile: "rfc9068_profile"
        case .rfc9068ProfileAuthz: "rfc9068_profile_authz"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateResourceServerResponseContent {
    public enum SigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case rs256
        case rs512
        case ps256
        case other(String)
    }
}

extension Auth0.UpdateResourceServerResponseContent {
    public enum TokenDialect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessToken
        case accessTokenAuthz
        case rfc9068Profile
        case rfc9068ProfileAuthz
        case other(String)
    }
}
