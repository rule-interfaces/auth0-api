public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Anomaly: Anomaly.Interface, Sendable {
        public protocol Interface {
            var blocks: Auth0Contracts1.Anomaly.Blocks { get }
        }
    }
}

extension Auth0Contracts1.Anomaly: HTTP.Interface {}
