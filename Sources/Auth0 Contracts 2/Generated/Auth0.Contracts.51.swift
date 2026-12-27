public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sms: Sms.Interface, Sendable {
        public protocol Interface {
            var providers: Auth0Contracts2.Guardian.Factors.Sms.Providers { get }
            var selectedProvider: Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider { get }
            var templates: Auth0Contracts2.Guardian.Factors.Sms.Templates { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Sms: HTTP.Interface {}
