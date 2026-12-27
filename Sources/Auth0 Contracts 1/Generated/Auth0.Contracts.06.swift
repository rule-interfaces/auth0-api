public import Auth0_Types
public import Auth0_Types_1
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

extension Auth0Contracts1.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Modules: Modules.Interface, Sendable {
        public protocol Interface {
            var actions: Auth0Contracts1.Actions.Modules.Actions { get }
            var versions: Auth0Contracts1.Actions.Modules.Versions { get }
            func list(_ query: Auth0Contracts1.Actions.Modules.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.GetActionModulesResponseContent
            func create(_ request: Auth0Contracts1.Actions.Modules.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateActionModuleResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetActionModuleResponseContent
            func update(id: String, _ request: Auth0Contracts1.Actions.Modules.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateActionModuleResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func rollback(id: String, _ request: Auth0Contracts1.Actions.Modules.Request.Rollback) async throws(Auth0.Failure) -> Auth0.RollbackActionModuleResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Modules: HTTP.Interface {}

extension Auth0Contracts1.Actions.Modules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/modules"
        HTTP.Query.form(Auth0Contracts1.Actions.Modules.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Actions.Modules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/modules"
        HTTP.Body.json(Auth0Contracts1.Actions.Modules.Request.Create.self)
    }
}

extension Auth0Contracts1.Actions.Modules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/modules"
        \.id
    }
}

extension Auth0Contracts1.Actions.Modules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/actions/modules"
        \.id
        HTTP.Body.json(Auth0Contracts1.Actions.Modules.Request.Update.self)
    }
}

extension Auth0Contracts1.Actions.Modules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions/modules"
        \.id
    }
}

extension Auth0Contracts1.Actions.Modules.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/modules"
        \.id
        "rollback"
        HTTP.Body.json(Auth0Contracts1.Actions.Modules.Request.Rollback.self)
    }
}

extension Auth0Contracts1.Actions.Modules {
    public enum Request {}
}

extension Auth0Contracts1.Actions.Modules.Request {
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

extension Auth0Contracts1.Actions.Modules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var code: String
        public var secrets: [Auth0.ActionModuleSecretRequest]?
        public var dependencies: [Auth0.ActionModuleDependencyRequest]?
        public var apiVersion: String?
        public var publish: Bool?

        public init(
            name: String,
            code: String,
            secrets: [Auth0.ActionModuleSecretRequest]? = nil,
            dependencies: [Auth0.ActionModuleDependencyRequest]? = nil,
            apiVersion: String? = nil,
            publish: Bool? = nil
        ) {
            self.name = name
            self.code = code
            self.secrets = secrets
            self.dependencies = dependencies
            self.apiVersion = apiVersion
            self.publish = publish
        }
    }
}

extension Auth0Contracts1.Actions.Modules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var secrets: [Auth0.ActionModuleSecretRequest]?
        public var dependencies: [Auth0.ActionModuleDependencyRequest]?

        public init(code: String? = nil, secrets: [Auth0.ActionModuleSecretRequest]? = nil, dependencies: [Auth0.ActionModuleDependencyRequest]? = nil) {
            self.code = code
            self.secrets = secrets
            self.dependencies = dependencies
        }
    }
}

extension Auth0Contracts1.Actions.Modules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        public var moduleVersionId: String

        public init(moduleVersionId: String) {
            self.moduleVersionId = moduleVersionId
        }
    }
}
