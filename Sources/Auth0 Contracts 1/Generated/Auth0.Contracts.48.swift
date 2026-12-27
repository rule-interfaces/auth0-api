public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(id: String, _ request: Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction) async throws(Auth0.Failure) -> Auth0.RotateConnectionsKeysResponseContent
        }
    }
}

extension Auth0Contracts1.Connections.Keys.Rotate: HTTP.Interface {}

extension Auth0Contracts1.Connections.Keys.Rotate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "keys/rotate"
        HTTP.Body.json(Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction.self)
    }
}

extension Auth0Contracts1.Connections.Keys.Rotate {
    public enum RequestValues {}
}

extension Auth0Contracts1.Connections.Keys.Rotate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var signingAlg: Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction.SigningAlg?

        public init(signingAlg: Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction.SigningAlg? = nil) {
            self.signingAlg = signingAlg
        }
    }
}

extension Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction.SigningAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "PS256": .ps256
            case "PS384": .ps384
            case "ES256": .es256
            case "ES384": .es384
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .es256: "ES256"
        case .es384: "ES384"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Connections.Keys.Rotate.RequestValues.CallAsFunction {
    public enum SigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case rs512
        case ps256
        case ps384
        case es256
        case es384
        case other(String)
    }
}
