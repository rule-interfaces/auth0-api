public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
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

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts3.Organizations.Invitations.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationInvitationsResponseContent
            func create(
                id: String,
                _ headers: Auth0Contracts3.Organizations.Invitations.Request.CreateHeaders,
                _ request: Auth0Contracts3.Organizations.Invitations.Request.Create
            ) async throws(Auth0.Failure) -> Auth0.CreateOrganizationInvitationResponseContent
            func get(
                id: String,
                invitationId: String,
                _ query: Auth0Contracts3.Organizations.Invitations.Request.GetQuery
            ) async throws(Auth0.Failure) -> Auth0.GetOrganizationInvitationResponseContent
            func delete(id: String, invitationId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.Invitations: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Invitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "invitations"
        HTTP.Query.form(Auth0Contracts3.Organizations.Invitations.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Invitations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "invitations"
        HTTP.Header.record(Auth0Contracts3.Organizations.Invitations.Request.CreateHeaders.self)
        HTTP.Body.json(Auth0Contracts3.Organizations.Invitations.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.Invitations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "invitations"
        \.invitationId
        HTTP.Query.form(Auth0Contracts3.Organizations.Invitations.Request.GetQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Invitations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "invitations"
        \.invitationId
    }
}

extension Auth0Contracts3.Organizations.Invitations {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Invitations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var fields: String?
        public var includeFields: Bool?
        public var sort: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, fields: String? = nil, includeFields: Bool? = nil, sort: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.fields = fields
            self.includeFields = includeFields
            self.sort = sort
        }
    }
}

extension Auth0Contracts3.Organizations.Invitations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}

extension Auth0Contracts3.Organizations.Invitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inviter: Auth0.OrganizationInvitationInviter
        public var invitee: Auth0.OrganizationInvitationInvitee
        public var clientId: String
        public var connectionId: String?
        public var appMetadata: JSON?
        public var userMetadata: JSON?
        public var ttlSec: Int64?
        public var roles: [String]?
        public var sendInvitationEmail: Bool?

        public init(
            inviter: Auth0.OrganizationInvitationInviter,
            invitee: Auth0.OrganizationInvitationInvitee,
            clientId: String,
            connectionId: String? = nil,
            appMetadata: JSON? = nil,
            userMetadata: JSON? = nil,
            ttlSec: Int64? = nil,
            roles: [String]? = nil,
            sendInvitationEmail: Bool? = nil
        ) {
            self.inviter = inviter
            self.invitee = invitee
            self.clientId = clientId
            self.connectionId = connectionId
            self.appMetadata = appMetadata
            self.userMetadata = userMetadata
            self.ttlSec = ttlSec
            self.roles = roles
            self.sendInvitationEmail = sendInvitationEmail
        }
    }
}

extension Auth0Contracts3.Organizations.Invitations.Request {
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

extension Auth0Contracts3.Organizations.Invitations.Request.CreateHeaders {
    public static var names: [String] { ["auth0-custom-domain"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(auth0CustomDomain: values.auth0CustomDomain)
    }

    public var values: Values { .init(auth0CustomDomain: auth0CustomDomain) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Auth0Contracts3.Organizations.Invitations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("auth0-custom-domain")
        public var auth0CustomDomain: String?

        public init(auth0CustomDomain: String? = nil) {
            self.auth0CustomDomain = auth0CustomDomain
        }
    }
}
