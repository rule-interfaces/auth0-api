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

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Auth0Contracts3.Organizations.Search.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.SearchOrganizationsPaginatedResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Search: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations/search"
        HTTP.Query.form(Auth0Contracts3.Organizations.Search.Request.GetQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Search {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var parser: Auth0Contracts3.Organizations.Search.Request.GetQuery.Parser?
        public var take: Int64?
        public var from: String?
        public var sort: Auth0Contracts3.Organizations.Search.Request.GetQuery.Sort?

        public init(
            q: String? = nil,
            parser: Auth0Contracts3.Organizations.Search.Request.GetQuery.Parser? = nil,
            take: Int64? = nil,
            from: String? = nil,
            sort: Auth0Contracts3.Organizations.Search.Request.GetQuery.Sort? = nil
        ) {
            self.q = q
            self.parser = parser
            self.take = take
            self.from = from
            self.sort = sort
        }
    }
}

extension Auth0Contracts3.Organizations.Search.Request.GetQuery.Parser {
    public var description: String { rawValue }
}

extension Auth0Contracts3.Organizations.Search.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension Auth0Contracts3.Organizations.Search.Request.GetQuery {
    public enum Parser: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scim
        case lucene
    }
}

extension Auth0Contracts3.Organizations.Search.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case displayName = "display_name"
        case createdAt = "created_at"
    }
}
