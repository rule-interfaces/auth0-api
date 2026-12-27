public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Guardian.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Duo: Duo.Interface, Sendable {
        public protocol Interface {
            var settings: Auth0Contracts2.Guardian.Factors.Duo.Settings { get }
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Duo: HTTP.Interface {}
