public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var customSigning: Auth0Contracts3.Keys.CustomSigning { get }
            var encryption: Auth0Contracts3.Keys.Encryption { get }
            var networkAcls: Auth0Contracts3.Keys.NetworkAcls { get }
            var signing: Auth0Contracts3.Keys.Signing { get }
        }
    }
}

extension Auth0Contracts3.Keys: HTTP.Interface {}
