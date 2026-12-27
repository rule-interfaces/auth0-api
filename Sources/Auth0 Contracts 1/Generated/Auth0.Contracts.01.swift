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

extension Auth0Contracts1.Actions.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(actionId: String, _ query: Auth0Contracts1.Actions.Actions.Versions.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListActionVersionsPaginatedResponseContent
            func get(actionId: String, id: String) async throws(Auth0.Failure) -> Auth0.GetActionVersionResponseContent
            func deploy(actionId: String, id: String, _ request: Auth0Contracts1.Actions.Actions.Versions.Request.Deploy) async throws(Auth0.Failure) -> Auth0.DeployActionVersionResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Versions: HTTP.Interface {}

extension Auth0Contracts1.Actions.Actions.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/actions"
        \.actionId
        "versions"
        HTTP.Query.form(Auth0Contracts1.Actions.Actions.Versions.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Actions.Actions.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/actions"
        \.actionId
        "versions"
        \.id
    }
}

extension Auth0Contracts1.Actions.Actions.Versions.Deploy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/actions"
        \.actionId
        "versions"
        \.id
        "deploy"
        HTTP.Body.json(Auth0Contracts1.Actions.Actions.Versions.Request.Deploy.self)
    }
}

extension Auth0Contracts1.Actions.Actions.Versions {
    public enum Request {}
}

extension Auth0Contracts1.Actions.Actions.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deploy: Hashable, Sendable, JSON.Coded {
        public var updateDraft: Bool?

        public init(updateDraft: Bool? = nil) {
            self.updateDraft = updateDraft
        }
    }
}
