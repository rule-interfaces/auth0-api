public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import Auth0_Types_6
import Coder_Macros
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
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var versions: Auth0Contracts1.Actions.Actions.Versions { get }
            func list(_ query: Auth0Contracts1.Actions.Actions.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListActionsPaginatedResponseContent
            func create(_ request: Auth0Contracts1.Actions.Actions.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateActionResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetActionResponseContent
            func update(id: String, _ request: Auth0Contracts1.Actions.Actions.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateActionResponseContent
            func delete(id: String, _ query: Auth0Contracts1.Actions.Actions.Request.DeleteQuery) async throws(Auth0.Failure)
            func deploy(id: String) async throws(Auth0.Failure) -> Auth0.DeployActionResponseContent
            func test(id: String, _ request: Auth0Contracts1.Actions.Actions.Request.Test) async throws(Auth0.Failure) -> Auth0.TestActionResponseContent
        }
    }
}

extension Auth0Contracts1.Actions.Actions: HTTP.Interface {}

extension Auth0Contracts1.Actions.Actions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/actions"
        HTTP.Query.form(Auth0Contracts1.Actions.Actions.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Actions.Actions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/actions"
        HTTP.Body.json(Auth0Contracts1.Actions.Actions.Request.Create.self)
    }
}

extension Auth0Contracts1.Actions.Actions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/actions"
        \.id
    }
}

extension Auth0Contracts1.Actions.Actions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/actions/actions"
        \.id
        HTTP.Body.json(Auth0Contracts1.Actions.Actions.Request.Update.self)
    }
}

extension Auth0Contracts1.Actions.Actions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions/actions"
        \.id
        HTTP.Query.form(Auth0Contracts1.Actions.Actions.Request.DeleteQuery.self)
    }
}

extension Auth0Contracts1.Actions.Actions.Deploy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/actions"
        \.id
        "deploy"
    }
}

extension Auth0Contracts1.Actions.Actions.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/actions"
        \.id
        "test"
        HTTP.Body.json(Auth0Contracts1.Actions.Actions.Request.Test.self)
    }
}

extension Auth0Contracts1.Actions.Actions {
    public enum Request {}
}

extension Auth0Contracts1.Actions.Actions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("triggerId")
        public var triggerId: Auth0Contracts1.Actions.Actions.Request.ListQuery.TriggerId?
        @Named("actionName")
        public var actionName: String?
        public var deployed: Bool?
        public var page: Int64?
        public var perPage: Int64?
        public var installed: Bool?

        public init(
            triggerId: Auth0Contracts1.Actions.Actions.Request.ListQuery.TriggerId? = nil,
            actionName: String? = nil,
            deployed: Bool? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            installed: Bool? = nil
        ) {
            self.triggerId = triggerId
            self.actionName = actionName
            self.deployed = deployed
            self.page = page
            self.perPage = perPage
            self.installed = installed
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var supportedTriggers: [Auth0.ActionTrigger]
        public var code: String?
        public var dependencies: [Auth0.ActionVersionDependency]?
        public var runtime: String?
        public var secrets: [Auth0.ActionSecretRequest]?
        public var modules: [Auth0.ActionModuleReference]?
        public var deploy: Bool?

        public init(
            name: String,
            supportedTriggers: [Auth0.ActionTrigger],
            code: String? = nil,
            dependencies: [Auth0.ActionVersionDependency]? = nil,
            runtime: String? = nil,
            secrets: [Auth0.ActionSecretRequest]? = nil,
            modules: [Auth0.ActionModuleReference]? = nil,
            deploy: Bool? = nil
        ) {
            self.name = name
            self.supportedTriggers = supportedTriggers
            self.code = code
            self.dependencies = dependencies
            self.runtime = runtime
            self.secrets = secrets
            self.modules = modules
            self.deploy = deploy
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var supportedTriggers: [Auth0.ActionTrigger]?
        public var code: String?
        public var dependencies: [Auth0.ActionVersionDependency]?
        public var runtime: String?
        public var secrets: [Auth0.ActionSecretRequest]?
        public var modules: [Auth0.ActionModuleReference]?

        public init(
            name: String? = nil,
            supportedTriggers: [Auth0.ActionTrigger]? = nil,
            code: String? = nil,
            dependencies: [Auth0.ActionVersionDependency]? = nil,
            runtime: String? = nil,
            secrets: [Auth0.ActionSecretRequest]? = nil,
            modules: [Auth0.ActionModuleReference]? = nil
        ) {
            self.name = name
            self.supportedTriggers = supportedTriggers
            self.code = code
            self.dependencies = dependencies
            self.runtime = runtime
            self.secrets = secrets
            self.modules = modules
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var payload: JSON

        public init(payload: JSON) {
            self.payload = payload
        }
    }
}

extension Auth0Contracts1.Actions.Actions.Request.ListQuery.TriggerId {
    public var description: String { rawValue }
}

extension Auth0Contracts1.Actions.Actions.Request.ListQuery {
    public enum TriggerId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case postLogin = "post-login"
        case credentialsExchange = "credentials-exchange"
        case preUserRegistration = "pre-user-registration"
        case postUserRegistration = "post-user-registration"
        case postChangePassword = "post-change-password"
        case sendPhoneMessage = "send-phone-message"
        case customPhoneProvider = "custom-phone-provider"
        case customEmailProvider = "custom-email-provider"
        case passwordResetPostChallenge = "password-reset-post-challenge"
        case customTokenExchange = "custom-token-exchange"
        case eventStream = "event-stream"
        case passwordHashMigration = "password-hash-migration"
        case loginPostIdentifier = "login-post-identifier"
        case signupPostIdentifier = "signup-post-identifier"
        case postCredentialValidation = "post-credential-validation"
    }
}
