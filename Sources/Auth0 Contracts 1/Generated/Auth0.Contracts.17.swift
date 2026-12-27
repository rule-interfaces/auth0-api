public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.AttackProtection.Captcha {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Auth0.Failure) -> [Auth0.AttackProtectionCaptchaPolicy]
            func create(_ request: Auth0Contracts1.AttackProtection.Captcha.Policies.Request.Create) async throws(Auth0.Failure) -> Auth0.AttackProtectionCaptchaPolicy
        }
    }
}

extension Auth0Contracts1.AttackProtection.Captcha.Policies: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.Captcha.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/captcha/policies"
    }
}

extension Auth0Contracts1.AttackProtection.Captcha.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/attack-protection/captcha/policies"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.Captcha.Policies.Request.Create.self)
    }
}

extension Auth0Contracts1.AttackProtection.Captcha.Policies {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.Captcha.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var priority: Int64
        public var match: Auth0.AttackProtectionCaptchaPolicyMatch
        public var action: Auth0.AttackProtectionCaptchaPolicyActionInput
        public var description: String?

        public init(name: String, priority: Int64, match: Auth0.AttackProtectionCaptchaPolicyMatch, action: Auth0.AttackProtectionCaptchaPolicyActionInput, description: String? = nil) {
            self.name = name
            self.priority = priority
            self.match = match
            self.action = action
            self.description = description
        }
    }
}
