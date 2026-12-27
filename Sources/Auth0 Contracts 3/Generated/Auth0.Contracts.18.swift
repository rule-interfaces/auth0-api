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
public import JSON
public import JSON_Macros

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkAcls: NetworkAcls.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts3.NetworkAcls.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListNetworkAclsResponseContent
            func create(_ request: Auth0Contracts3.NetworkAcls.Request.Create) async throws(Auth0.Failure)
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetNetworkAclsResponseContent
            func replace(id: String, _ request: Auth0Contracts3.NetworkAcls.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetNetworkAclsResponseContent
            func update(id: String, _ request: Auth0Contracts3.NetworkAcls.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateNetworkAclResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.NetworkAcls: HTTP.Interface {}

extension Auth0Contracts3.NetworkAcls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/network-acls"
        HTTP.Query.form(Auth0Contracts3.NetworkAcls.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.NetworkAcls.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/network-acls"
        HTTP.Body.json(Auth0Contracts3.NetworkAcls.Request.Create.self)
    }
}

extension Auth0Contracts3.NetworkAcls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/network-acls"
        \.id
    }
}

extension Auth0Contracts3.NetworkAcls.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/network-acls"
        \.id
        HTTP.Body.json(Auth0Contracts3.NetworkAcls.Request.Replace.self)
    }
}

extension Auth0Contracts3.NetworkAcls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/network-acls"
        \.id
        HTTP.Body.json(Auth0Contracts3.NetworkAcls.Request.Update.self)
    }
}

extension Auth0Contracts3.NetworkAcls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/network-acls"
        \.id
    }
}

extension Auth0Contracts3.NetworkAcls {
    public enum Request {}
}

extension Auth0Contracts3.NetworkAcls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts3.NetworkAcls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var active: Bool
        public var rule: Auth0.NetworkAclRule
        public var priority: Double?

        public init(description: String, active: Bool, rule: Auth0.NetworkAclRule, priority: Double? = nil) {
            self.description = description
            self.active = active
            self.rule = rule
            self.priority = priority
        }
    }
}

extension Auth0Contracts3.NetworkAcls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var active: Bool
        public var rule: Auth0.NetworkAclRule
        public var priority: Double?

        public init(description: String, active: Bool, rule: Auth0.NetworkAclRule, priority: Double? = nil) {
            self.description = description
            self.active = active
            self.rule = rule
            self.priority = priority
        }
    }
}

extension Auth0Contracts3.NetworkAcls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var active: Bool?
        public var priority: Double?
        public var rule: Auth0.NetworkAclRule?

        public init(description: String? = nil, active: Bool? = nil, priority: Double? = nil, rule: Auth0.NetworkAclRule? = nil) {
            self.description = description
            self.active = active
            self.priority = priority
            self.rule = rule
        }
    }
}
