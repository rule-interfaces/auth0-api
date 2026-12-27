public import Auth0_Types
public import Auth0_Types_2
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
public import JSON
public import JSON_Macros

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimitPolicies: RateLimitPolicies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts3.RateLimitPolicies.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListRateLimitPoliciesPaginatedResponseContent
            func create(_ request: Auth0Contracts3.RateLimitPolicies.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateRateLimitPolicyResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetRateLimitPolicyResponseContent
            func update(id: String, _ request: Auth0Contracts3.RateLimitPolicies.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateRateLimitPolicyResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.RateLimitPolicies: HTTP.Interface {}

extension Auth0Contracts3.RateLimitPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rate-limit-policies"
        HTTP.Query.form(Auth0Contracts3.RateLimitPolicies.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.RateLimitPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rate-limit-policies"
        HTTP.Body.json(Auth0Contracts3.RateLimitPolicies.Request.Create.self)
    }
}

extension Auth0Contracts3.RateLimitPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rate-limit-policies"
        \.id
    }
}

extension Auth0Contracts3.RateLimitPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rate-limit-policies"
        \.id
        HTTP.Body.json(Auth0Contracts3.RateLimitPolicies.Request.Update.self)
    }
}

extension Auth0Contracts3.RateLimitPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rate-limit-policies"
        \.id
    }
}

extension Auth0Contracts3.RateLimitPolicies {
    public enum Request {}
}

extension Auth0Contracts3.RateLimitPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var resource: String?
        public var consumer: String?
        public var consumerSelector: String?
        public var take: Int64?
        public var from: String?

        public init(resource: String? = nil, consumer: String? = nil, consumerSelector: String? = nil, take: Int64? = nil, from: String? = nil) {
            self.resource = resource
            self.consumer = consumer
            self.consumerSelector = consumerSelector
            self.take = take
            self.from = from
        }
    }
}

extension Auth0Contracts3.RateLimitPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let resource: Auth0Contracts3.RateLimitPolicies.Request.Create.Resource
        public let consumer: Auth0Contracts3.RateLimitPolicies.Request.Create.Consumer
        public var consumerSelector: String
        public var configuration: Auth0.RateLimitPolicyConfiguration

        public init(consumerSelector: String, configuration: Auth0.RateLimitPolicyConfiguration) {
            self.consumerSelector = consumerSelector
            self.configuration = configuration
            self.resource = .oauthAuthenticationApi
            self.consumer = .client
        }

        private init(
            resource: Auth0Contracts3.RateLimitPolicies.Request.Create.Resource,
            consumer: Auth0Contracts3.RateLimitPolicies.Request.Create.Consumer,
            consumerSelector: String,
            configuration: Auth0.RateLimitPolicyConfiguration
        ) {
            self.resource = resource
            self.consumer = consumer
            self.consumerSelector = consumerSelector
            self.configuration = configuration
        }
    }
}

extension Auth0Contracts3.RateLimitPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var configuration: Auth0.PatchRateLimitPolicyConfigurationRequestContent

        public init(configuration: Auth0.PatchRateLimitPolicyConfigurationRequestContent) {
            self.configuration = configuration
        }
    }
}

extension Auth0Contracts3.RateLimitPolicies.Request.Create.Resource {
    public var description: String { rawValue }
}

extension Auth0Contracts3.RateLimitPolicies.Request.Create.Consumer {
    public var description: String { rawValue }
}

extension Auth0Contracts3.RateLimitPolicies.Request.Create {
    public enum Resource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthAuthenticationApi = "oauth_authentication_api"
    }
}

extension Auth0Contracts3.RateLimitPolicies.Request.Create {
    public enum Consumer: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
