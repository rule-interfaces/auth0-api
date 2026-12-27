public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vault: Vault.Interface, Sendable {
        public protocol Interface {
            var connections: Auth0Contracts2.Flows.Vault.Connections { get }
        }
    }
}

extension Auth0Contracts2.Flows.Vault: HTTP.Interface {}
