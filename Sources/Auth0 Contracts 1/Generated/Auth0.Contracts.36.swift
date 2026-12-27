public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cimd: Cimd.Interface, Sendable {
        public protocol Interface {
            var preview: Auth0Contracts1.Clients.Cimd.Preview { get }
            var register: Auth0Contracts1.Clients.Cimd.Register { get }
        }
    }
}

extension Auth0Contracts1.Clients.Cimd: HTTP.Interface {}
