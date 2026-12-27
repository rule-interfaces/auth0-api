public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors.Sms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var twilio: Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Sms.Providers: HTTP.Interface {}
