public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts4.Rules.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListRulesResponseContent
            func create(_ request: Auth0Contracts4.Rules.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateRuleResponseContent
            func get(id: String, _ query: Auth0Contracts4.Rules.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetRuleResponseContent
            func update(id: String, _ request: Auth0Contracts4.Rules.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateRuleResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Rules: HTTP.Interface {}

extension Auth0Contracts4.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rules"
        HTTP.Query.form(Auth0Contracts4.Rules.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rules"
        HTTP.Body.json(Auth0Contracts4.Rules.Request.Create.self)
    }
}

extension Auth0Contracts4.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rules"
        \.id
        HTTP.Query.form(Auth0Contracts4.Rules.Request.GetQuery.self)
    }
}

extension Auth0Contracts4.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rules"
        \.id
        HTTP.Body.json(Auth0Contracts4.Rules.Request.Update.self)
    }
}

extension Auth0Contracts4.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rules"
        \.id
    }
}

extension Auth0Contracts4.Rules {
    public enum Request {}
}

extension Auth0Contracts4.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var enabled: Bool?
        public var fields: String?
        public var includeFields: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, enabled: Bool? = nil, fields: String? = nil, includeFields: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.enabled = enabled
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts4.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var script: String
        public var order: Double?
        public var enabled: Bool?

        public init(name: String, script: String, order: Double? = nil, enabled: Bool? = nil) {
            self.name = name
            self.script = script
            self.order = order
            self.enabled = enabled
        }
    }
}

extension Auth0Contracts4.Rules.Request {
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

extension Auth0Contracts4.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var script: String?
        public var name: String?
        public var order: Double?
        public var enabled: Bool?

        public init(script: String? = nil, name: String? = nil, order: Double? = nil, enabled: Bool? = nil) {
            self.script = script
            self.name = name
            self.order = order
            self.enabled = enabled
        }
    }
}
