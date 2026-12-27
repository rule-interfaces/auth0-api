public import Auth0_Types
public import Auth0_Types_5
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

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            var vault: Auth0Contracts2.Flows.Vault { get }
            var executions: Auth0Contracts2.Flows.Executions { get }
            func list(_ query: Auth0Contracts2.Flows.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListFlowsResponseContent
            func create(_ request: Auth0Contracts2.Flows.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateFlowResponseContent
            func get(id: String, _ query: Auth0Contracts2.Flows.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetFlowResponseContent
            func update(id: String, _ request: Auth0Contracts2.Flows.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateFlowResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Flows: HTTP.Interface {}

extension Auth0Contracts2.Flows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/flows"
        HTTP.Query.form(Auth0Contracts2.Flows.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Flows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/flows"
        HTTP.Body.json(Auth0Contracts2.Flows.Request.Create.self)
    }
}

extension Auth0Contracts2.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/flows"
        \.id
        HTTP.Query.form(Auth0Contracts2.Flows.Request.GetQuery.self)
    }
}

extension Auth0Contracts2.Flows.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/flows"
        \.id
        HTTP.Body.json(Auth0Contracts2.Flows.Request.Update.self)
    }
}

extension Auth0Contracts2.Flows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/flows"
        \.id
    }
}

extension Auth0Contracts2.Flows {
    public enum Request {}
}

extension Auth0Contracts2.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var hydrate: [String]?
        public var synchronous: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, hydrate: [String]? = nil, synchronous: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.hydrate = hydrate
            self.synchronous = synchronous
        }
    }
}

extension Auth0Contracts2.Flows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var actions: [Auth0.FlowAction]?

        public init(name: String, actions: [Auth0.FlowAction]? = nil) {
            self.name = name
            self.actions = actions
        }
    }
}

extension Auth0Contracts2.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hydrate: [Auth0Contracts2.Flows.Request.GetQuery.Hydrate]?

        public init(hydrate: [Auth0Contracts2.Flows.Request.GetQuery.Hydrate]? = nil) {
            self.hydrate = hydrate
        }
    }
}

extension Auth0Contracts2.Flows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var actions: [Auth0.FlowAction]?

        public init(name: String? = nil, actions: [Auth0.FlowAction]? = nil) {
            self.name = name
            self.actions = actions
        }
    }
}

extension Auth0Contracts2.Flows.Request.GetQuery.Hydrate {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Flows.Request.GetQuery {
    public enum Hydrate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case formCount = "form_count"
        case forms
    }
}
