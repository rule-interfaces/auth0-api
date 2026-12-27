public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1.Anomaly {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blocks: Blocks.Interface, Sendable {
        public protocol Interface {
            var ips: Auth0Contracts1.Anomaly.Blocks.Ips { get }
        }
    }
}

extension Auth0Contracts1.Anomaly.Blocks: HTTP.Interface {}
