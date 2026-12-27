public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Phone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorPhoneTemplatesResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Phone.Templates.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorPhoneTemplatesResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Templates: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Phone.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/phone/templates"
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/phone/templates"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Phone.Templates.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Templates {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Phone.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enrollmentMessage: String
        public var verificationMessage: String

        public init(enrollmentMessage: String, verificationMessage: String) {
            self.enrollmentMessage = enrollmentMessage
            self.verificationMessage = verificationMessage
        }
    }
}
