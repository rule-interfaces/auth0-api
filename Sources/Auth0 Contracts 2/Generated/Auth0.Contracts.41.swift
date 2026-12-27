public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fcm: Fcm.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request.Replace) async throws(Auth0.Failure) -> JSON
            func update(_ request: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request.Update) async throws(Auth0.Failure) -> JSON
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/push-notification/providers/fcm"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/guardian/factors/push-notification/providers/fcm"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request.Update.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var serverKey: String?

        public init(serverKey: String? = nil) {
            self.serverKey = serverKey
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var serverKey: String?

        public init(serverKey: String? = nil) {
            self.serverKey = serverKey
        }
    }
}
