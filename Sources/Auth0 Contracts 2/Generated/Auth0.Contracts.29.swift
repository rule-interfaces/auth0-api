public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Duo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorDuoSettingsResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Duo.Settings.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorDuoSettingsResponseContent
            func update(_ request: Auth0Contracts2.Guardian.Factors.Duo.Settings.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateGuardianFactorDuoSettingsResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/duo/settings"
    }
}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/duo/settings"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Duo.Settings.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/guardian/factors/duo/settings"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Duo.Settings.Request.Update.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var ikey: String?
        public var skey: String?
        public var host: String?

        public init(ikey: String? = nil, skey: String? = nil, host: String? = nil) {
            self.ikey = ikey
            self.skey = skey
            self.host = host
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Duo.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ikey: String?
        public var skey: String?
        public var host: String?

        public init(ikey: String? = nil, skey: String? = nil, host: String? = nil) {
            self.ikey = ikey
            self.skey = skey
            self.host = host
        }
    }
}
