public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RulesConfigs: RulesConfigs.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Auth0.Failure) -> [Auth0.RulesConfig]
            func replace(key: String, _ request: Auth0Contracts4.RulesConfigs.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetRulesConfigResponseContent
            func delete(key: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.RulesConfigs: HTTP.Interface {}

extension Auth0Contracts4.RulesConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rules-configs"
    }
}

extension Auth0Contracts4.RulesConfigs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rules-configs"
        \.key
        HTTP.Body.json(Auth0Contracts4.RulesConfigs.Request.Replace.self)
    }
}

extension Auth0Contracts4.RulesConfigs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rules-configs"
        \.key
    }
}

extension Auth0Contracts4.RulesConfigs {
    public enum Request {}
}

extension Auth0Contracts4.RulesConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}
