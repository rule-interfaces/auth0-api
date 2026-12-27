public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetEmailFactorSettingsResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Email.Settings.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetEmailFactorSettingsResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Email.Settings: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Email.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/email/settings"
    }
}

extension Auth0Contracts2.Guardian.Factors.Email.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/email/settings"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Email.Settings.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Email.Settings {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Email.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var otpLength: Int64
        public var otpExpirationTime: Int64

        public init(otpLength: Int64, otpExpirationTime: Int64) {
            self.otpLength = otpLength
            self.otpExpirationTime = otpExpirationTime
        }
    }
}
