public import Auth0_Types
public import Auth0_Types_2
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

extension Auth0Contracts1.Actions.Triggers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            func list(triggerId: String, _ query: Auth0Contracts1.Actions.Triggers.Bindings.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListActionBindingsPaginatedResponseContent
            func update(triggerId: String, _ request: Auth0Contracts1.Actions.Triggers.Bindings.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateActionBindingsResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Triggers.Bindings: HTTP.Interface {}

extension Auth0Contracts1.Actions.Triggers.Bindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/triggers"
        \.triggerId
        "bindings"
        HTTP.Query.form(Auth0Contracts1.Actions.Triggers.Bindings.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Actions.Triggers.Bindings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/actions/triggers"
        \.triggerId
        "bindings"
        HTTP.Body.json(Auth0Contracts1.Actions.Triggers.Bindings.Request.Update.self)
    }
}

extension Auth0Contracts1.Actions.Triggers.Bindings {
    public enum Request {}
}

extension Auth0Contracts1.Actions.Triggers.Bindings.Request {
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

extension Auth0Contracts1.Actions.Triggers.Bindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bindings: [Auth0.ActionBindingWithRef]?

        public init(bindings: [Auth0.ActionBindingWithRef]? = nil) {
            self.bindings = bindings
        }
    }
}
