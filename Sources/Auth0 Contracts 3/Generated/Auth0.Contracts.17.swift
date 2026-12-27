public import Auth0_Types
public import Auth0_Types_4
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

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts3.Logs.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListLogResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetLogResponseContent
        }
    }
}

extension Auth0Contracts3.Logs: HTTP.Interface {}

extension Auth0Contracts3.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs"
        HTTP.Query.form(Auth0Contracts3.Logs.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs"
        \.id
    }
}

extension Auth0Contracts3.Logs {
    public enum Request {}
}

extension Auth0Contracts3.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var sort: String?
        public var fields: String?
        public var includeFields: Bool?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?
        public var search: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            sort: String? = nil,
            fields: String? = nil,
            includeFields: Bool? = nil,
            includeTotals: Bool? = nil,
            from: String? = nil,
            take: Int64? = nil,
            search: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.sort = sort
            self.fields = fields
            self.includeFields = includeFields
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
            self.search = search
        }
    }
}
