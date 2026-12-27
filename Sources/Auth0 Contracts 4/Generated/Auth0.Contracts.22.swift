public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tickets: Tickets.Interface, Sendable {
        public protocol Interface {
            var emailVerification: Auth0Contracts4.Tickets.EmailVerification { get }
            var passwordChange: Auth0Contracts4.Tickets.PasswordChange { get }
        }
    }
}

extension Auth0Contracts4.Tickets: HTTP.Interface {}
