public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var activeUsers: Auth0Contracts4.Stats.ActiveUsers { get }
            var daily: Auth0Contracts4.Stats.Daily { get }
        }
    }
}

extension Auth0Contracts4.Stats: HTTP.Interface {}
