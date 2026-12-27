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

extension Auth0Contracts3.ResourceServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Auth0Contracts3.ResourceServers.Search.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.SearchResourceServersResponseContent
        }
    }
}

extension Auth0Contracts3.ResourceServers.Search: HTTP.Interface {}

extension Auth0Contracts3.ResourceServers.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/resource-servers/search"
        HTTP.Query.form(Auth0Contracts3.ResourceServers.Search.Request.GetQuery.self)
    }
}

extension Auth0Contracts3.ResourceServers.Search {
    public enum Request {}
}

extension Auth0Contracts3.ResourceServers.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var parser: Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Parser?
        public var fields: String?
        public var includeFields: Bool?
        public var take: Int64?
        public var from: String?
        public var sort: Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Sort?

        public init(
            q: String? = nil,
            parser: Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Parser? = nil,
            fields: String? = nil,
            includeFields: Bool? = nil,
            take: Int64? = nil,
            from: String? = nil,
            sort: Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Sort? = nil
        ) {
            self.q = q
            self.parser = parser
            self.fields = fields
            self.includeFields = includeFields
            self.take = take
            self.from = from
            self.sort = sort
        }
    }
}

extension Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Parser {
    public var description: String { rawValue }
}

extension Auth0Contracts3.ResourceServers.Search.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension Auth0Contracts3.ResourceServers.Search.Request.GetQuery {
    public enum Parser: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scim
        case lucene
    }
}

extension Auth0Contracts3.ResourceServers.Search.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identifier
        case name
        case updatedAt = "updated_at"
    }
}
