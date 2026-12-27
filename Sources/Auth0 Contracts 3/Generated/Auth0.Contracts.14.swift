public import Auth0_Types
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts3.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signing: Signing.Interface, Sendable {
        public protocol Interface {
            var rotate: Auth0Contracts3.Keys.Signing.Rotate { get }
            var revoke: Auth0Contracts3.Keys.Signing.Revoke { get }
            func list() async throws(Auth0.Failure) -> [Auth0.SigningKeys]
            func get(kid: String) async throws(Auth0.Failure) -> Auth0.GetSigningKeysResponseContent
        }
    }
}

extension Auth0Contracts3.Keys.Signing: HTTP.Interface {}

extension Auth0Contracts3.Keys.Signing.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/signing"
    }
}

extension Auth0Contracts3.Keys.Signing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/signing"
        \.kid
    }
}
