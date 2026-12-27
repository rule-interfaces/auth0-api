public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            var duo: Auth0Contracts2.Guardian.Factors.Duo { get }
            var email: Auth0Contracts2.Guardian.Factors.Email { get }
            var phone: Auth0Contracts2.Guardian.Factors.Phone { get }
            var pushNotification: Auth0Contracts2.Guardian.Factors.PushNotification { get }
            var sms: Auth0Contracts2.Guardian.Factors.Sms { get }
            func list() async throws(Auth0.Failure) -> [Auth0.GuardianFactor]
            func replace(name: String, _ request: Auth0Contracts2.Guardian.Factors.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors"
    }
}

extension Auth0Contracts2.Guardian.Factors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors"
        \.name
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
