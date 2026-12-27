public import Auth0_Types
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
import JSON

extension Auth0Contracts2.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            func list(flowId: String, _ query: Auth0Contracts2.Flows.Executions.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.GetFlowsExecutionsResponseContent
            func get(flowId: String, executionId: String, _ query: Auth0Contracts2.Flows.Executions.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetFlowExecutionResponseContent
            func delete(flowId: String, executionId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Flows.Executions: HTTP.Interface {}

extension Auth0Contracts2.Flows.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/flows"
        \.flowId
        "executions"
        HTTP.Query.form(Auth0Contracts2.Flows.Executions.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Flows.Executions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/flows"
        \.flowId
        "executions"
        \.executionId
        HTTP.Query.form(Auth0Contracts2.Flows.Executions.Request.GetQuery.self)
    }
}

extension Auth0Contracts2.Flows.Executions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/flows"
        \.flowId
        "executions"
        \.executionId
    }
}

extension Auth0Contracts2.Flows.Executions {
    public enum Request {}
}

extension Auth0Contracts2.Flows.Executions.Request {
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

extension Auth0Contracts2.Flows.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hydrate: [String]?

        public init(hydrate: [String]? = nil) {
            self.hydrate = hydrate
        }
    }
}
