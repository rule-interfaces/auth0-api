public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors.Phone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var twilio: Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Providers: HTTP.Interface {}
