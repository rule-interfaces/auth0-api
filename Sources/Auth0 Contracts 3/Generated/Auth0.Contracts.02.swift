public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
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

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hooks: Hooks.Interface, Sendable {
        public protocol Interface {
            var secrets: Auth0Contracts3.Hooks.Secrets { get }
            func list(_ query: Auth0Contracts3.Hooks.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListHooksResponseContent
            func create(_ request: Auth0Contracts3.Hooks.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateHookResponseContent
            func get(id: String, _ query: Auth0Contracts3.Hooks.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetHookResponseContent
            func update(id: String, _ request: Auth0Contracts3.Hooks.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateHookResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Hooks: HTTP.Interface {}

extension Auth0Contracts3.Hooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/hooks"
        HTTP.Query.form(Auth0Contracts3.Hooks.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Hooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hooks"
        HTTP.Body.json(Auth0Contracts3.Hooks.Request.Create.self)
    }
}

extension Auth0Contracts3.Hooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/hooks"
        \.id
        HTTP.Query.form(Auth0Contracts3.Hooks.Request.GetQuery.self)
    }
}

extension Auth0Contracts3.Hooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/hooks"
        \.id
        HTTP.Body.json(Auth0Contracts3.Hooks.Request.Update.self)
    }
}

extension Auth0Contracts3.Hooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/hooks"
        \.id
    }
}

extension Auth0Contracts3.Hooks {
    public enum Request {}
}

extension Auth0Contracts3.Hooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var enabled: Bool?
        public var fields: String?
        @Named("triggerId")
        public var triggerId: Auth0Contracts3.Hooks.Request.ListQuery.TriggerId?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeTotals: Bool? = nil,
            enabled: Bool? = nil,
            fields: String? = nil,
            triggerId: Auth0Contracts3.Hooks.Request.ListQuery.TriggerId? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.enabled = enabled
            self.fields = fields
            self.triggerId = triggerId
        }
    }
}

extension Auth0Contracts3.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var script: String
        @Named("triggerId")
        public var triggerId: Auth0Contracts3.Hooks.Request.Create.TriggerId
        public var enabled: Bool?
        public var dependencies: [String: String]?

        public init(name: String, script: String, triggerId: Auth0Contracts3.Hooks.Request.Create.TriggerId, enabled: Bool? = nil, dependencies: [String: String]? = nil) {
            self.name = name
            self.script = script
            self.triggerId = triggerId
            self.enabled = enabled
            self.dependencies = dependencies
        }
    }
}

extension Auth0Contracts3.Hooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension Auth0Contracts3.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var script: String?
        public var enabled: Bool?
        public var dependencies: [String: String]?

        public init(name: String? = nil, script: String? = nil, enabled: Bool? = nil, dependencies: [String: String]? = nil) {
            self.name = name
            self.script = script
            self.enabled = enabled
            self.dependencies = dependencies
        }
    }
}

extension Auth0Contracts3.Hooks.Request.ListQuery.TriggerId {
    public var description: String { rawValue }
}

extension Auth0Contracts3.Hooks.Request.ListQuery {
    public enum TriggerId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case credentialsExchange = "credentials-exchange"
        case preUserRegistration = "pre-user-registration"
        case postUserRegistration = "post-user-registration"
        case postChangePassword = "post-change-password"
        case sendPhoneMessage = "send-phone-message"
    }
}

extension Auth0Contracts3.Hooks.Request.Create.TriggerId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credentials-exchange": .credentialsExchange
            case "pre-user-registration": .preUserRegistration
            case "post-user-registration": .postUserRegistration
            case "post-change-password": .postChangePassword
            case "send-phone-message": .sendPhoneMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credentialsExchange: "credentials-exchange"
        case .preUserRegistration: "pre-user-registration"
        case .postUserRegistration: "post-user-registration"
        case .postChangePassword: "post-change-password"
        case .sendPhoneMessage: "send-phone-message"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Hooks.Request.Create {
    public enum TriggerId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credentialsExchange
        case preUserRegistration
        case postUserRegistration
        case postChangePassword
        case sendPhoneMessage
        case other(String)
    }
}
