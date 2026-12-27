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

extension Auth0Contracts1.Actions.Modules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Auth0Contracts1.Actions.Modules.Actions.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetActionModuleActionsResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Modules.Actions: HTTP.Interface {}

extension Auth0Contracts1.Actions.Modules.Actions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/modules"
        \.id
        "actions"
        HTTP.Query.form(Auth0Contracts1.Actions.Modules.Actions.Request.GetQuery.self)
    }
}

extension Auth0Contracts1.Actions.Modules.Actions {
    public enum Request {}
}

extension Auth0Contracts1.Actions.Modules.Actions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}
