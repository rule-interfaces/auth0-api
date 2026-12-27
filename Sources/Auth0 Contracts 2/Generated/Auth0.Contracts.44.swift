public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors.PushNotification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var apns: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns { get }
            var fcm: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm { get }
            var fcmv1: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1 { get }
            var sns: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers: HTTP.Interface {}
