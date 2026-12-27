public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Guardian: Guardian.Interface, Sendable {
        public protocol Interface {
            var enrollments: Auth0Contracts2.Guardian.Enrollments { get }
            var factors: Auth0Contracts2.Guardian.Factors { get }
            var policies: Auth0Contracts2.Guardian.Policies { get }
            var settings: Auth0Contracts2.Guardian.Settings { get }
        }
    }
}

extension Auth0Contracts2.Guardian: HTTP.Interface {}
