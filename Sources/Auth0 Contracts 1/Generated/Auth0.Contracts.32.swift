public import Auth0_Types
public import Auth0_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.ClientGrants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts1.ClientGrants.Organizations.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListClientGrantOrganizationsResponseContent
        }
    }
}

extension Auth0Contracts1.ClientGrants.Organizations: HTTP.Interface {}

extension Auth0Contracts1.ClientGrants.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/client-grants"
        \.id
        "organizations"
        HTTP.Query.form(Auth0Contracts1.ClientGrants.Organizations.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.ClientGrants.Organizations {
    public enum Request {}
}

extension Auth0Contracts1.ClientGrants.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
        }
    }
}
