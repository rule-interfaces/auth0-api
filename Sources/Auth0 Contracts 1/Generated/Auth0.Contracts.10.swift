public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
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

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts1.Agents.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListAgentsResponseContent
            func create(_ request: Auth0Contracts1.Agents.Request.Create) async throws(Auth0.Failure) -> Auth0.AgentResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.AgentResponseContent
            func update(id: String, _ request: Auth0Contracts1.Agents.Request.Update) async throws(Auth0.Failure) -> Auth0.AgentResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Agents: HTTP.Interface {}

extension Auth0Contracts1.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agents"
        HTTP.Query.form(Auth0Contracts1.Agents.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/agents"
        HTTP.Body.json(Auth0Contracts1.Agents.Request.Create.self)
    }
}

extension Auth0Contracts1.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agents"
        \.id
    }
}

extension Auth0Contracts1.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/agents"
        \.id
        HTTP.Body.json(Auth0Contracts1.Agents.Request.Update.self)
    }
}

extension Auth0Contracts1.Agents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/agents"
        \.id
    }
}

extension Auth0Contracts1.Agents {
    public enum Request {}
}

extension Auth0Contracts1.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var clientId: String?
        public var externalAgentId: String?
        public var metadata: JSON?

        public init(name: String, clientId: String? = nil, externalAgentId: String? = nil, metadata: JSON? = nil) {
            self.name = name
            self.clientId = clientId
            self.externalAgentId = externalAgentId
            self.metadata = metadata
        }
    }
}

extension Auth0Contracts1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var metadata: JSON?

        public init(name: String? = nil, metadata: JSON? = nil) {
            self.name = name
            self.metadata = metadata
        }
    }
}
