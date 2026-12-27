public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experimentation: Experimentation.Interface, Sendable {
        public protocol Interface {
            var experiments: Auth0Contracts2.Experimentation.Experiments { get }
            var featureFlags: Auth0Contracts2.Experimentation.FeatureFlags { get }
            var segments: Auth0Contracts2.Experimentation.Segments { get }
        }
    }
}

extension Auth0Contracts2.Experimentation: HTTP.Interface {}
