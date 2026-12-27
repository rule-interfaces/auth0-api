public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts3.Keys.Signing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Auth0.Failure) -> Auth0.RotateSigningKeysResponseContent
        }
    }
}

extension Auth0Contracts3.Keys.Signing.Rotate: HTTP.Interface {}

extension Auth0Contracts3.Keys.Signing.Rotate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/keys/signing/rotate"
    }
}
