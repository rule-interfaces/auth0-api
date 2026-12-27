public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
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
    public struct NetworkAcls: NetworkAcls.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Auth0.Failure) -> Auth0.GetAllKeysNetworkAclsResponseContent
            func create(_ request: Auth0Contracts3.Keys.NetworkAcls.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateKeysNetworkAclsResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.NetworkAclKey
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Keys.NetworkAcls: HTTP.Interface {}

extension Auth0Contracts3.Keys.NetworkAcls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/network-acls"
    }
}

extension Auth0Contracts3.Keys.NetworkAcls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/keys/network-acls"
        HTTP.Body.json(Auth0Contracts3.Keys.NetworkAcls.Request.Create.self)
    }
}

extension Auth0Contracts3.Keys.NetworkAcls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/network-acls"
        \.id
    }
}

extension Auth0Contracts3.Keys.NetworkAcls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/keys/network-acls"
        \.id
    }
}

extension Auth0Contracts3.Keys.NetworkAcls {
    public enum Request {}
}

extension Auth0Contracts3.Keys.NetworkAcls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let alg: Auth0Contracts3.Keys.NetworkAcls.Request.Create.Alg
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
            self.alg = .hmacSha256
        }

        private init(name: String, alg: Auth0Contracts3.Keys.NetworkAcls.Request.Create.Alg, value: String) {
            self.name = name
            self.alg = alg
            self.value = value
        }
    }
}

extension Auth0Contracts3.Keys.NetworkAcls.Request.Create.Alg {
    public var description: String { rawValue }
}

extension Auth0Contracts3.Keys.NetworkAcls.Request.Create {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hmacSha256 = "hmac-sha256"
    }
}
