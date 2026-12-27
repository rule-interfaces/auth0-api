public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var actions: Auth0Contracts1.Actions.Actions { get }
            var executions: Auth0Contracts1.Actions.Executions { get }
            var modules: Auth0Contracts1.Actions.Modules { get }
            var triggers: Auth0Contracts1.Actions.Triggers { get }
        }
    }
}

extension Auth0Contracts1.Actions: HTTP.Interface {}
