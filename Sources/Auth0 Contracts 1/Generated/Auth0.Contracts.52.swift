public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScimConfiguration: ScimConfiguration.Interface, Sendable {
        public protocol Interface {
            var defaultMapping: Auth0Contracts1.Connections.ScimConfiguration.DefaultMapping { get }
            var tokens: Auth0Contracts1.Connections.ScimConfiguration.Tokens { get }
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetScimConfigurationResponseContent
            func create(id: String, _ request: Auth0Contracts1.Connections.ScimConfiguration.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateScimConfigurationResponseContent
            func update(id: String, _ request: Auth0Contracts1.Connections.ScimConfiguration.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateScimConfigurationResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration: HTTP.Interface {}

extension Auth0Contracts1.Connections.ScimConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "scim-configuration"
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "scim-configuration"
        HTTP.Body.json(Auth0Contracts1.Connections.ScimConfiguration.Request.Create.self)
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/connections"
        \.id
        "scim-configuration"
        HTTP.Body.json(Auth0Contracts1.Connections.ScimConfiguration.Request.Update.self)
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connections"
        \.id
        "scim-configuration"
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration {
    public enum Request {}
}

extension Auth0Contracts1.Connections.ScimConfiguration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userIdAttribute: String?
        public var mapping: [Auth0.ScimMappingItem]?

        public init(userIdAttribute: String? = nil, mapping: [Auth0.ScimMappingItem]? = nil) {
            self.userIdAttribute = userIdAttribute
            self.mapping = mapping
        }
    }
}

extension Auth0Contracts1.Connections.ScimConfiguration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var userIdAttribute: String
        public var mapping: [Auth0.ScimMappingItem]

        public init(userIdAttribute: String, mapping: [Auth0.ScimMappingItem]) {
            self.userIdAttribute = userIdAttribute
            self.mapping = mapping
        }
    }
}
