public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts3.Organizations.Members.EffectiveRoles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var groups: Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources.Groups { get }
        }
    }
}

extension Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources: HTTP.Interface {}
