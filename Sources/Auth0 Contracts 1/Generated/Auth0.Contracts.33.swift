public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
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
    public struct ClientGrants: ClientGrants.Interface, Sendable {
        public protocol Interface {
            var search: Auth0Contracts1.ClientGrants.Search { get }
            var organizations: Auth0Contracts1.ClientGrants.Organizations { get }
            func list(_ query: Auth0Contracts1.ClientGrants.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListClientGrantResponseContent
            func create(_ request: Auth0Contracts1.ClientGrants.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateClientGrantResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetClientGrantResponseContent
            func update(id: String, _ request: Auth0Contracts1.ClientGrants.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateClientGrantResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.ClientGrants: HTTP.Interface {}

extension Auth0Contracts1.ClientGrants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/client-grants"
        HTTP.Query.form(Auth0Contracts1.ClientGrants.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.ClientGrants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/client-grants"
        HTTP.Body.json(Auth0Contracts1.ClientGrants.Request.Create.self)
    }
}

extension Auth0Contracts1.ClientGrants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/client-grants/search")
        "api/v2/client-grants"
        \.id
    }
}

extension Auth0Contracts1.ClientGrants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/client-grants"
        \.id
        HTTP.Body.json(Auth0Contracts1.ClientGrants.Request.Update.self)
    }
}

extension Auth0Contracts1.ClientGrants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/client-grants"
        \.id
    }
}

extension Auth0Contracts1.ClientGrants {
    public enum Request {}
}

extension Auth0Contracts1.ClientGrants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?
        public var audience: String?
        public var clientId: String?
        public var allowAnyOrganization: Bool?
        public var subjectType: Auth0Contracts1.ClientGrants.Request.ListQuery.SubjectType?
        public var defaultFor: String?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            includeTotals: Bool? = nil,
            from: String? = nil,
            take: Int64? = nil,
            audience: String? = nil,
            clientId: String? = nil,
            allowAnyOrganization: Bool? = nil,
            subjectType: Auth0Contracts1.ClientGrants.Request.ListQuery.SubjectType? = nil,
            defaultFor: String? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
            self.audience = audience
            self.clientId = clientId
            self.allowAnyOrganization = allowAnyOrganization
            self.subjectType = subjectType
            self.defaultFor = defaultFor
        }
    }
}

extension Auth0Contracts1.ClientGrants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var audience: String
        public var clientId: String?
        public var defaultFor: String?
        public var organizationUsage: Auth0Contracts1.ClientGrants.Request.Create.OrganizationUsage?
        public var allowAnyOrganization: Bool?
        public var scope: [String]?
        public var subjectType: Auth0Contracts1.ClientGrants.Request.Create.SubjectType?
        public var authorizationDetailsTypes: [String]?
        public var allowAllScopes: Bool?

        public init(
            audience: String,
            clientId: String? = nil,
            defaultFor: String? = nil,
            organizationUsage: Auth0Contracts1.ClientGrants.Request.Create.OrganizationUsage? = nil,
            allowAnyOrganization: Bool? = nil,
            scope: [String]? = nil,
            subjectType: Auth0Contracts1.ClientGrants.Request.Create.SubjectType? = nil,
            authorizationDetailsTypes: [String]? = nil,
            allowAllScopes: Bool? = nil
        ) {
            self.audience = audience
            self.clientId = clientId
            self.defaultFor = defaultFor
            self.organizationUsage = organizationUsage
            self.allowAnyOrganization = allowAnyOrganization
            self.scope = scope
            self.subjectType = subjectType
            self.authorizationDetailsTypes = authorizationDetailsTypes
            self.allowAllScopes = allowAllScopes
        }
    }
}

extension Auth0Contracts1.ClientGrants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var scope: [String]?
        public var organizationUsage: Auth0Contracts1.ClientGrants.Request.Update.OrganizationUsage?
        public var allowAnyOrganization: Bool?
        public var authorizationDetailsTypes: [String]?
        public var allowAllScopes: Bool?

        public init(
            scope: [String]? = nil,
            organizationUsage: Auth0Contracts1.ClientGrants.Request.Update.OrganizationUsage? = nil,
            allowAnyOrganization: Bool? = nil,
            authorizationDetailsTypes: [String]? = nil,
            allowAllScopes: Bool? = nil
        ) {
            self.scope = scope
            self.organizationUsage = organizationUsage
            self.allowAnyOrganization = allowAnyOrganization
            self.authorizationDetailsTypes = authorizationDetailsTypes
            self.allowAllScopes = allowAllScopes
        }
    }
}

extension Auth0Contracts1.ClientGrants.Request.ListQuery.SubjectType {
    public var description: String { rawValue }
}

extension Auth0Contracts1.ClientGrants.Request.ListQuery {
    public enum SubjectType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case client
        case user
        case anonymousUser = "anonymous_user"
    }
}

extension Auth0Contracts1.ClientGrants.Request.Create.OrganizationUsage {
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

extension Auth0Contracts1.ClientGrants.Request.Create.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "user": .user
            case "anonymous_user": .anonymousUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .user: "user"
        case .anonymousUser: "anonymous_user"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.ClientGrants.Request.Create {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}

extension Auth0Contracts1.ClientGrants.Request.Create {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case user
        case anonymousUser
        case other(String)
    }
}

extension Auth0Contracts1.ClientGrants.Request.Update.OrganizationUsage {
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

extension Auth0Contracts1.ClientGrants.Request.Update {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}
