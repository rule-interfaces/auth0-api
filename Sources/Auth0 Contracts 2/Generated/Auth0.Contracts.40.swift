public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apns: Apns.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderApnsResponseContent
            func replace(
                _ request: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request.Replace
            ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPushNotificationApnsResponseContent
            func update(
                _ request: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateGuardianFactorsProviderPushNotificationApnsResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/push-notification/providers/apns"
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/push-notification/providers/apns"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/guardian/factors/push-notification/providers/apns"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request.Update.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var sandbox: Bool?
        public var bundleId: String?
        public var p12: String?

        public init(sandbox: Bool? = nil, bundleId: String? = nil, p12: String? = nil) {
            self.sandbox = sandbox
            self.bundleId = bundleId
            self.p12 = p12
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var sandbox: Bool?
        public var bundleId: String?
        public var p12: String?

        public init(sandbox: Bool? = nil, bundleId: String? = nil, p12: String? = nil) {
            self.sandbox = sandbox
            self.bundleId = bundleId
            self.p12 = p12
        }
    }
}
