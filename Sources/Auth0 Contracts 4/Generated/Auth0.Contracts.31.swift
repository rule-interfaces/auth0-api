public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4.Users.EffectivePermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var effectiveRoles: Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles { get }
        }
    }
}

extension Auth0Contracts4.Users.EffectivePermissions.Sources: HTTP.Interface {}
