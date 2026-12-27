public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4.VerifiableCredentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            var templates: Auth0Contracts4.VerifiableCredentials.Verification.Templates { get }
        }
    }
}

extension Auth0Contracts4.VerifiableCredentials.Verification: HTTP.Interface {}
