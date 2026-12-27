public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PushNotification: PushNotification.Interface, Sendable {
        public protocol Interface {
            var providers: Auth0Contracts2.Guardian.Factors.PushNotification.Providers { get }
            var selectedProvider: Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification: HTTP.Interface {}
