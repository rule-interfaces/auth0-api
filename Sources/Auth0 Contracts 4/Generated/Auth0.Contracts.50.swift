public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5
public import Auth0_Types_6
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var authenticationMethods: Auth0Contracts4.Users.AuthenticationMethods { get }
            var authenticators: Auth0Contracts4.Users.Authenticators { get }
            var connectedAccounts: Auth0Contracts4.Users.ConnectedAccounts { get }
            var effectivePermissions: Auth0Contracts4.Users.EffectivePermissions { get }
            var effectiveRoles: Auth0Contracts4.Users.EffectiveRoles { get }
            var enrollments: Auth0Contracts4.Users.Enrollments { get }
            var groups: Auth0Contracts4.Users.Groups { get }
            var identities: Auth0Contracts4.Users.Identities { get }
            var logs: Auth0Contracts4.Users.Logs { get }
            var multifactor: Auth0Contracts4.Users.Multifactor { get }
            var organizations: Auth0Contracts4.Users.Organizations { get }
            var permissions: Auth0Contracts4.Users.Permissions { get }
            var riskAssessments: Auth0Contracts4.Users.RiskAssessments { get }
            var roles: Auth0Contracts4.Users.Roles { get }
            var refreshTokens: Auth0Contracts4.Users.RefreshTokens { get }
            var sessions: Auth0Contracts4.Users.Sessions { get }
            func list(_ query: Auth0Contracts4.Users.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUsersResponseContent
            func create(_ headers: Auth0Contracts4.Users.Request.CreateHeaders, _ request: Auth0Contracts4.Users.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateUserResponseContent
            func get(id: String, _ query: Auth0Contracts4.Users.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetUserResponseContent
            func update(
                id: String,
                _ headers: Auth0Contracts4.Users.Request.UpdateHeaders,
                _ request: Auth0Contracts4.Users.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateUserResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func recoveryCodeRegeneration(id: String) async throws(Auth0.Failure) -> Auth0.RegenerateUsersRecoveryCodeResponseContent
            func revokeAccess(id: String, _ request: Auth0Contracts4.Users.Request.RevokeAccess) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users: HTTP.Interface {}

extension Auth0Contracts4.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        HTTP.Query.form(Auth0Contracts4.Users.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        HTTP.Header.record(Auth0Contracts4.Users.Request.CreateHeaders.self)
        HTTP.Body.json(Auth0Contracts4.Users.Request.Create.self)
    }
}

extension Auth0Contracts4.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        HTTP.Query.form(Auth0Contracts4.Users.Request.GetQuery.self)
    }
}

extension Auth0Contracts4.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/users"
        \.id
        HTTP.Header.record(Auth0Contracts4.Users.Request.UpdateHeaders.self)
        HTTP.Body.json(Auth0Contracts4.Users.Request.Update.self)
    }
}

extension Auth0Contracts4.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.id
    }
}

extension Auth0Contracts4.Users.RecoveryCodeRegeneration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        \.id
        "recovery-code-regeneration"
    }
}

extension Auth0Contracts4.Users.RevokeAccess: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        \.id
        "revoke-access"
        HTTP.Body.json(Auth0Contracts4.Users.Request.RevokeAccess.self)
    }
}

extension Auth0Contracts4.Users {
    public enum Request {}
}

extension Auth0Contracts4.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var sort: String?
        public var connection: String?
        public var fields: String?
        public var includeFields: Bool?
        public var q: String?
        public var searchEngine: Auth0Contracts4.Users.Request.ListQuery.SearchEngine?
        public var primaryOrder: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeTotals: Bool? = nil,
            sort: String? = nil,
            connection: String? = nil,
            fields: String? = nil,
            includeFields: Bool? = nil,
            q: String? = nil,
            searchEngine: Auth0Contracts4.Users.Request.ListQuery.SearchEngine? = nil,
            primaryOrder: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.sort = sort
            self.connection = connection
            self.fields = fields
            self.includeFields = includeFields
            self.q = q
            self.searchEngine = searchEngine
            self.primaryOrder = primaryOrder
        }
    }
}

extension Auth0Contracts4.Users.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts4.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phoneNumber: String?
        public var userMetadata: JSON?
        public var blocked: Bool?
        public var emailVerified: Bool?
        public var phoneVerified: Bool?
        public var appMetadata: JSON?
        public var givenName: String?
        public var familyName: String?
        public var name: String?
        public var nickname: String?
        public var picture: String?
        public var userId: String?
        public var password: String?
        public var verifyEmail: Bool?
        public var username: String?

        public init(
            connection: String,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phoneNumber: String? = nil,
            userMetadata: JSON? = nil,
            blocked: Bool? = nil,
            emailVerified: Bool? = nil,
            phoneVerified: Bool? = nil,
            appMetadata: JSON? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            name: String? = nil,
            nickname: String? = nil,
            picture: String? = nil,
            userId: String? = nil,
            password: String? = nil,
            verifyEmail: Bool? = nil,
            username: String? = nil
        ) {
            self.connection = connection
            self.email = email
            self.phoneNumber = phoneNumber
            self.userMetadata = userMetadata
            self.blocked = blocked
            self.emailVerified = emailVerified
            self.phoneVerified = phoneVerified
            self.appMetadata = appMetadata
            self.givenName = givenName
            self.familyName = familyName
            self.name = name
            self.nickname = nickname
            self.picture = picture
            self.userId = userId
            self.password = password
            self.verifyEmail = verifyEmail
            self.username = username
        }
    }
}

extension Auth0Contracts4.Users.Request {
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

extension Auth0Contracts4.Users.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts4.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool?
        public var emailVerified: Bool?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phoneNumber: String?
        public var phoneVerified: Bool?
        public var userMetadata: JSON?
        public var appMetadata: JSON?
        public var givenName: String?
        public var familyName: String?
        public var name: String?
        public var nickname: String?
        public var picture: String?
        public var verifyEmail: Bool?
        public var verifyPhoneNumber: Bool?
        public var password: String?
        public var connection: String?
        public var clientId: String?
        public var username: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            blocked: Bool? = nil,
            emailVerified: Bool? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phoneNumber: String? = nil,
            phoneVerified: Bool? = nil,
            userMetadata: JSON? = nil,
            appMetadata: JSON? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            name: String? = nil,
            nickname: String? = nil,
            picture: String? = nil,
            verifyEmail: Bool? = nil,
            verifyPhoneNumber: Bool? = nil,
            password: String? = nil,
            connection: String? = nil,
            clientId: String? = nil,
            username: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.blocked = blocked
            self.emailVerified = emailVerified
            self.email = email
            self.phoneNumber = phoneNumber
            self.phoneVerified = phoneVerified
            self.userMetadata = userMetadata
            self.appMetadata = appMetadata
            self.givenName = givenName
            self.familyName = familyName
            self.name = name
            self.nickname = nickname
            self.picture = picture
            self.verifyEmail = verifyEmail
            self.verifyPhoneNumber = verifyPhoneNumber
            self.password = password
            self.connection = connection
            self.clientId = clientId
            self.username = username
            self.additional = additional
        }
    }
}

extension Auth0Contracts4.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeAccess: Hashable, Sendable, JSON.Coded {
        public var sessionId: String?
        public var preserveRefreshTokens: Bool?

        public init(sessionId: String? = nil, preserveRefreshTokens: Bool? = nil) {
            self.sessionId = sessionId
            self.preserveRefreshTokens = preserveRefreshTokens
        }
    }
}

extension Auth0Contracts4.Users.Request.ListQuery.SearchEngine {
    public var description: String { rawValue }
}

extension Auth0Contracts4.Users.Request.ListQuery {
    public enum SearchEngine: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case v1
        case v2
        case v3
    }
}

extension Auth0Contracts4.Users.Request.CreateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts4.Users.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts4.Users.Request.UpdateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts4.Users.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}
