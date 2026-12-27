public import Auth0_Types
public import Auth0_Types_1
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

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientGrants: ClientGrants.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts3.Organizations.ClientGrants.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationClientGrantsResponseContent
            func create(id: String, _ request: Auth0Contracts3.Organizations.ClientGrants.Request.Create) async throws(Auth0.Failure) -> Auth0.AssociateOrganizationClientGrantResponseContent
            func delete(id: String, grantId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.ClientGrants: HTTP.Interface {}

extension Auth0Contracts3.Organizations.ClientGrants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "client-grants"
        HTTP.Query.form(Auth0Contracts3.Organizations.ClientGrants.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.ClientGrants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "client-grants"
        HTTP.Body.json(Auth0Contracts3.Organizations.ClientGrants.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.ClientGrants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "client-grants"
        \.grantId
    }
}

extension Auth0Contracts3.Organizations.ClientGrants {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.ClientGrants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var audience: String?
        public var clientId: String?
        public var grantIds: [String]?
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?

        public init(audience: String? = nil, clientId: String? = nil, grantIds: [String]? = nil, page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) {
            self.audience = audience
            self.clientId = clientId
            self.grantIds = grantIds
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts3.Organizations.ClientGrants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var grantId: String

        public init(grantId: String) {
            self.grantId = grantId
        }
    }
}
