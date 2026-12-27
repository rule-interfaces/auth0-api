public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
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

extension Auth0Contracts2.Flows.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.Flows.Vault.Connections.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListFlowsVaultConnectionsResponseContent
            func create(_ request: Auth0.CreateFlowsVaultConnectionRequestContent) async throws(Auth0.Failure) -> Auth0.CreateFlowsVaultConnectionResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetFlowsVaultConnectionResponseContent
            func update(id: String, _ request: Auth0Contracts2.Flows.Vault.Connections.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateFlowsVaultConnectionResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Flows.Vault.Connections: HTTP.Interface {}

extension Auth0Contracts2.Flows.Vault.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/flows/vault/connections"
        HTTP.Query.form(Auth0Contracts2.Flows.Vault.Connections.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Flows.Vault.Connections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/flows/vault/connections"
        HTTP.Body.json(Auth0.CreateFlowsVaultConnectionRequestContent.self)
    }
}

extension Auth0Contracts2.Flows.Vault.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/flows/vault/connections"
        \.id
    }
}

extension Auth0Contracts2.Flows.Vault.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/flows/vault/connections"
        \.id
        HTTP.Body.json(Auth0Contracts2.Flows.Vault.Connections.Request.Update.self)
    }
}

extension Auth0Contracts2.Flows.Vault.Connections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/flows/vault/connections"
        \.id
    }
}

extension Auth0Contracts2.Flows.Vault.Connections {
    public enum Request {}
}

extension Auth0Contracts2.Flows.Vault.Connections.Request {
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

extension Auth0Contracts2.Flows.Vault.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var setup: Auth0.UpdateFlowsVaultConnectionSetup?

        public init(name: String? = nil, setup: Auth0.UpdateFlowsVaultConnectionSetup? = nil) {
            self.name = name
            self.setup = setup
        }
    }
}
