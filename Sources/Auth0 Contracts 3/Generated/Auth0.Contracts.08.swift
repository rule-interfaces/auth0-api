public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomSigning: CustomSigning.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetCustomSigningKeysResponseContent
            func replace(_ request: Auth0Contracts3.Keys.CustomSigning.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetCustomSigningKeysResponseContent
            func delete() async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Keys.CustomSigning: HTTP.Interface {}

extension Auth0Contracts3.Keys.CustomSigning.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/custom-signing"
    }
}

extension Auth0Contracts3.Keys.CustomSigning.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/keys/custom-signing"
        HTTP.Body.json(Auth0Contracts3.Keys.CustomSigning.Request.Replace.self)
    }
}

extension Auth0Contracts3.Keys.CustomSigning.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/keys/custom-signing"
    }
}

extension Auth0Contracts3.Keys.CustomSigning {
    public enum Request {}
}

extension Auth0Contracts3.Keys.CustomSigning.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var keys: [Auth0.CustomSigningKeyJWK]

        public init(keys: [Auth0.CustomSigningKeyJWK]) {
            self.keys = keys
        }
    }
}
