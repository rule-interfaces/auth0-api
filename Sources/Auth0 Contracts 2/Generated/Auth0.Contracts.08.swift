public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            var provider: Auth0Contracts2.Emails.Provider { get }
        }
    }
}

extension Auth0Contracts2.Emails: HTTP.Interface {}
