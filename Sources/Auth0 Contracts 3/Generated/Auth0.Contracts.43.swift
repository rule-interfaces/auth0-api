public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts3.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Screen: Screen.Interface, Sendable {
        public protocol Interface {
            var rendering: Auth0Contracts3.Prompts.Screen.Rendering { get }
        }
    }
}

extension Auth0Contracts3.Prompts.Screen: HTTP.Interface {}
