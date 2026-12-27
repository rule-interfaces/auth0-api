public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4.Users.Multifactor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var invalidateRememberBrowser: Auth0Contracts4.Users.Multifactor.Actions.InvalidateRememberBrowser { get }
        }
    }
}

extension Auth0Contracts4.Users.Multifactor.Actions: HTTP.Interface {}
