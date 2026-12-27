public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Phone: Phone.Interface, Sendable {
        public protocol Interface {
            var messageTypes: Auth0Contracts2.Guardian.Factors.Phone.MessageTypes { get }
            var providers: Auth0Contracts2.Guardian.Factors.Phone.Providers { get }
            var selectedProvider: Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider { get }
            var settings: Auth0Contracts2.Guardian.Factors.Phone.Settings { get }
            var templates: Auth0Contracts2.Guardian.Factors.Phone.Templates { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone: HTTP.Interface {}
