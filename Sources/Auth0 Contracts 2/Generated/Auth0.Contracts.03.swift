public import Auth0_Types
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.CustomDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetDefaultDomainResponseContent
            func update(_ request: Auth0Contracts2.CustomDomains.Default.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateDefaultDomainResponseContent
        }
    }
}

extension Auth0Contracts2.CustomDomains.Default: HTTP.Interface {}

extension Auth0Contracts2.CustomDomains.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/custom-domains/default"
    }
}

extension Auth0Contracts2.CustomDomains.Default.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/custom-domains/default"
        HTTP.Body.json(Auth0Contracts2.CustomDomains.Default.Request.Update.self)
    }
}

extension Auth0Contracts2.CustomDomains.Default {
    public enum Request {}
}

extension Auth0Contracts2.CustomDomains.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}
