public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerifiableCredentials: VerifiableCredentials.Interface, Sendable {
        public protocol Interface {
            var verification: Auth0Contracts4.VerifiableCredentials.Verification { get }
        }
    }
}

extension Auth0Contracts4.VerifiableCredentials: HTTP.Interface {}
