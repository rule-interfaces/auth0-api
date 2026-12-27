public import Auth0_Types
public import Auth0_Types_3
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
import JSON

extension Auth0Contracts1.Actions.Modules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts1.Actions.Modules.Versions.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.GetActionModuleVersionsResponseContent
            func create(id: String) async throws(Auth0.Failure) -> Auth0.CreateActionModuleVersionResponseContent
            func get(id: String, versionId: String) async throws(Auth0.Failure) -> Auth0.GetActionModuleVersionResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Modules.Versions: HTTP.Interface {}

extension Auth0Contracts1.Actions.Modules.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/modules"
        \.id
        "versions"
        HTTP.Query.form(Auth0Contracts1.Actions.Modules.Versions.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Actions.Modules.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/modules"
        \.id
        "versions"
    }
}

extension Auth0Contracts1.Actions.Modules.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/modules"
        \.id
        "versions"
        \.versionId
    }
}

extension Auth0Contracts1.Actions.Modules.Versions {
    public enum Request {}
}

extension Auth0Contracts1.Actions.Modules.Versions.Request {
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
