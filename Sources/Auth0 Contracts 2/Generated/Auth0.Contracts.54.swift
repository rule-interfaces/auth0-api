public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianSettingsResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Settings.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianSettingsResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Settings: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/settings"
    }
}

extension Auth0Contracts2.Guardian.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/settings"
        HTTP.Body.json(Auth0Contracts2.Guardian.Settings.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Settings {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var displayRememberMeCheckbox: Bool
        public var rememberMeDefaultValue: Bool
        public var mfaSessionInactivityTimeout: Int64
        public var mfaSessionOverallTimeout: Int64

        public init(displayRememberMeCheckbox: Bool, rememberMeDefaultValue: Bool, mfaSessionInactivityTimeout: Int64, mfaSessionOverallTimeout: Int64) {
            self.displayRememberMeCheckbox = displayRememberMeCheckbox
            self.rememberMeDefaultValue = rememberMeDefaultValue
            self.mfaSessionInactivityTimeout = mfaSessionInactivityTimeout
            self.mfaSessionOverallTimeout = mfaSessionOverallTimeout
        }
    }
}
