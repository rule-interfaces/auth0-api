public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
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

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceServers: ResourceServers.Interface, Sendable {
        public protocol Interface {
            var search: Auth0Contracts3.ResourceServers.Search { get }
            func list(_ query: Auth0Contracts3.ResourceServers.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListResourceServerResponseContent
            func create(_ request: Auth0Contracts3.ResourceServers.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateResourceServerResponseContent
            func get(id: String, _ query: Auth0Contracts3.ResourceServers.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetResourceServerResponseContent
            func update(id: String, _ request: Auth0Contracts3.ResourceServers.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateResourceServerResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.ResourceServers: HTTP.Interface {}

extension Auth0Contracts3.ResourceServers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/resource-servers"
        HTTP.Query.form(Auth0Contracts3.ResourceServers.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.ResourceServers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/resource-servers"
        HTTP.Body.json(Auth0Contracts3.ResourceServers.Request.Create.self)
    }
}

extension Auth0Contracts3.ResourceServers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/resource-servers/search")
        "api/v2/resource-servers"
        \.id
        HTTP.Query.form(Auth0Contracts3.ResourceServers.Request.GetQuery.self)
    }
}

extension Auth0Contracts3.ResourceServers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/resource-servers"
        \.id
        HTTP.Body.json(Auth0Contracts3.ResourceServers.Request.Update.self)
    }
}

extension Auth0Contracts3.ResourceServers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/resource-servers"
        \.id
    }
}

extension Auth0Contracts3.ResourceServers {
    public enum Request {}
}

extension Auth0Contracts3.ResourceServers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var identifiers: [String]?
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var includeFields: Bool?

        public init(identifiers: [String]? = nil, page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, includeFields: Bool? = nil) {
            self.identifiers = identifiers
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts3.ResourceServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var name: String?
        public var scopes: [Auth0.ResourceServerScope]?
        public var signingAlg: Auth0Contracts3.ResourceServers.Request.Create.SigningAlg?
        public var signingSecret: String?
        public var allowOfflineAccess: Bool?
        public var allowOnlineAccess: Bool?
        public var allowOnlineAccessWithEphemeralSessions: Bool?
        public var tokenLifetime: Int64?
        public var tokenLifetimeForAnonymousAccessTokens: Int64?
        public var tokenDialect: Auth0Contracts3.ResourceServers.Request.Create.TokenDialect?
        public var skipConsentForVerifiableFirstPartyClients: Bool?
        public var enforcePolicies: Bool?
        public var accessToken: Auth0.ResourceServerAccessToken?
        public var tokenEncryption: Auth0.ResourceServerTokenEncryption?
        public var consentPolicy: String?
        public var requireConsentNonRepudiation: Bool?
        public var authorizationDetails: [JSON]?
        public var proofOfPossession: Auth0.ResourceServerProofOfPossession?
        public var subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization?
        public var authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy?

        public init(
            identifier: String,
            name: String? = nil,
            scopes: [Auth0.ResourceServerScope]? = nil,
            signingAlg: Auth0Contracts3.ResourceServers.Request.Create.SigningAlg? = nil,
            signingSecret: String? = nil,
            allowOfflineAccess: Bool? = nil,
            allowOnlineAccess: Bool? = nil,
            allowOnlineAccessWithEphemeralSessions: Bool? = nil,
            tokenLifetime: Int64? = nil,
            tokenLifetimeForAnonymousAccessTokens: Int64? = nil,
            tokenDialect: Auth0Contracts3.ResourceServers.Request.Create.TokenDialect? = nil,
            skipConsentForVerifiableFirstPartyClients: Bool? = nil,
            enforcePolicies: Bool? = nil,
            accessToken: Auth0.ResourceServerAccessToken? = nil,
            tokenEncryption: Auth0.ResourceServerTokenEncryption? = nil,
            consentPolicy: String? = nil,
            requireConsentNonRepudiation: Bool? = nil,
            authorizationDetails: [JSON]? = nil,
            proofOfPossession: Auth0.ResourceServerProofOfPossession? = nil,
            subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization? = nil,
            authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy? = nil
        ) {
            self.identifier = identifier
            self.name = name
            self.scopes = scopes
            self.signingAlg = signingAlg
            self.signingSecret = signingSecret
            self.allowOfflineAccess = allowOfflineAccess
            self.allowOnlineAccess = allowOnlineAccess
            self.allowOnlineAccessWithEphemeralSessions = allowOnlineAccessWithEphemeralSessions
            self.tokenLifetime = tokenLifetime
            self.tokenLifetimeForAnonymousAccessTokens = tokenLifetimeForAnonymousAccessTokens
            self.tokenDialect = tokenDialect
            self.skipConsentForVerifiableFirstPartyClients = skipConsentForVerifiableFirstPartyClients
            self.enforcePolicies = enforcePolicies
            self.accessToken = accessToken
            self.tokenEncryption = tokenEncryption
            self.consentPolicy = consentPolicy
            self.requireConsentNonRepudiation = requireConsentNonRepudiation
            self.authorizationDetails = authorizationDetails
            self.proofOfPossession = proofOfPossession
            self.subjectTypeAuthorization = subjectTypeAuthorization
            self.authorizationPolicy = authorizationPolicy
        }
    }
}

extension Auth0Contracts3.ResourceServers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeFields: Bool?

        public init(includeFields: Bool? = nil) {
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts3.ResourceServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scopes: [Auth0.ResourceServerScope]?
        public var signingAlg: Auth0Contracts3.ResourceServers.Request.Update.SigningAlg?
        public var signingSecret: String?
        public var skipConsentForVerifiableFirstPartyClients: Bool?
        public var allowOfflineAccess: Bool?
        public var allowOnlineAccess: Bool?
        public var allowOnlineAccessWithEphemeralSessions: Bool?
        public var tokenLifetime: Int64?
        public var tokenLifetimeForAnonymousAccessTokens: Int64?
        public var tokenDialect: Auth0Contracts3.ResourceServers.Request.Update.TokenDialect?
        public var enforcePolicies: Bool?
        public var accessToken: Auth0.ResourceServerAccessToken?
        public var tokenEncryption: Auth0.ResourceServerTokenEncryption?
        public var consentPolicy: String?
        public var requireConsentNonRepudiation: Bool?
        public var authorizationDetails: [JSON]?
        public var proofOfPossession: Auth0.ResourceServerProofOfPossession?
        public var subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization?
        public var authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy?

        public init(
            name: String? = nil,
            scopes: [Auth0.ResourceServerScope]? = nil,
            signingAlg: Auth0Contracts3.ResourceServers.Request.Update.SigningAlg? = nil,
            signingSecret: String? = nil,
            skipConsentForVerifiableFirstPartyClients: Bool? = nil,
            allowOfflineAccess: Bool? = nil,
            allowOnlineAccess: Bool? = nil,
            allowOnlineAccessWithEphemeralSessions: Bool? = nil,
            tokenLifetime: Int64? = nil,
            tokenLifetimeForAnonymousAccessTokens: Int64? = nil,
            tokenDialect: Auth0Contracts3.ResourceServers.Request.Update.TokenDialect? = nil,
            enforcePolicies: Bool? = nil,
            accessToken: Auth0.ResourceServerAccessToken? = nil,
            tokenEncryption: Auth0.ResourceServerTokenEncryption? = nil,
            consentPolicy: String? = nil,
            requireConsentNonRepudiation: Bool? = nil,
            authorizationDetails: [JSON]? = nil,
            proofOfPossession: Auth0.ResourceServerProofOfPossession? = nil,
            subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization? = nil,
            authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy? = nil
        ) {
            self.name = name
            self.scopes = scopes
            self.signingAlg = signingAlg
            self.signingSecret = signingSecret
            self.skipConsentForVerifiableFirstPartyClients = skipConsentForVerifiableFirstPartyClients
            self.allowOfflineAccess = allowOfflineAccess
            self.allowOnlineAccess = allowOnlineAccess
            self.allowOnlineAccessWithEphemeralSessions = allowOnlineAccessWithEphemeralSessions
            self.tokenLifetime = tokenLifetime
            self.tokenLifetimeForAnonymousAccessTokens = tokenLifetimeForAnonymousAccessTokens
            self.tokenDialect = tokenDialect
            self.enforcePolicies = enforcePolicies
            self.accessToken = accessToken
            self.tokenEncryption = tokenEncryption
            self.consentPolicy = consentPolicy
            self.requireConsentNonRepudiation = requireConsentNonRepudiation
            self.authorizationDetails = authorizationDetails
            self.proofOfPossession = proofOfPossession
            self.subjectTypeAuthorization = subjectTypeAuthorization
            self.authorizationPolicy = authorizationPolicy
        }
    }
}

extension Auth0Contracts3.ResourceServers.Request.Create.SigningAlg {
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

extension Auth0Contracts3.ResourceServers.Request.Create.TokenDialect {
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

extension Auth0Contracts3.ResourceServers.Request.Create {
    public enum SigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case rs256
        case rs512
        case ps256
        case other(String)
    }
}

extension Auth0Contracts3.ResourceServers.Request.Create {
    public enum TokenDialect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessToken
        case accessTokenAuthz
        case rfc9068Profile
        case rfc9068ProfileAuthz
        case other(String)
    }
}

extension Auth0Contracts3.ResourceServers.Request.Update.SigningAlg {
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

extension Auth0Contracts3.ResourceServers.Request.Update.TokenDialect {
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

extension Auth0Contracts3.ResourceServers.Request.Update {
    public enum SigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case rs256
        case rs512
        case ps256
        case other(String)
    }
}

extension Auth0Contracts3.ResourceServers.Request.Update {
    public enum TokenDialect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessToken
        case accessTokenAuthz
        case rfc9068Profile
        case rfc9068ProfileAuthz
        case other(String)
    }
}
