public import Auth0_Types
public import Auth0_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var rotate: Auth0Contracts1.Connections.Keys.Rotate { get }
            func list(id: String) async throws(Auth0.Failure) -> [Auth0.ConnectionKey]
            func create(id: String, _ request: Auth0Contracts1.Connections.Keys.Request.Create) async throws(Auth0.Failure) -> [Auth0Contracts1.Connections.Keys.Reply.Create]
        }
    }
}

extension Auth0Contracts1.Connections.Keys: HTTP.Interface {}

extension Auth0Contracts1.Connections.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "keys"
    }
}

extension Auth0Contracts1.Connections.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "keys"
        HTTP.Body.json(Auth0Contracts1.Connections.Keys.Request.Create.self)
    }
}

extension Auth0Contracts1.Connections.Keys {
    public enum Request {}
}

extension Auth0Contracts1.Connections.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var signingAlg: Auth0Contracts1.Connections.Keys.Request.Create.SigningAlg?

        public init(signingAlg: Auth0Contracts1.Connections.Keys.Request.Create.SigningAlg? = nil) {
            self.signingAlg = signingAlg
        }
    }
}

extension Auth0Contracts1.Connections.Keys {
    public enum Reply {}
}

extension Auth0Contracts1.Connections.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var cert: String
        public var fingerprint: String
        public var thumbprint: String
        public var pkcs: String?
        public var current: Bool?
        public var next: Bool?
        public var currentSince: String?
        public var algorithm: String?
        public var keyUse: Auth0Contracts1.Connections.Keys.Reply.Create.KeyUse?
        public var subjectDn: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            kid: String,
            cert: String,
            fingerprint: String,
            thumbprint: String,
            pkcs: String? = nil,
            current: Bool? = nil,
            next: Bool? = nil,
            currentSince: String? = nil,
            algorithm: String? = nil,
            keyUse: Auth0Contracts1.Connections.Keys.Reply.Create.KeyUse? = nil,
            subjectDn: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.kid = kid
            self.cert = cert
            self.fingerprint = fingerprint
            self.thumbprint = thumbprint
            self.pkcs = pkcs
            self.current = current
            self.next = next
            self.currentSince = currentSince
            self.algorithm = algorithm
            self.keyUse = keyUse
            self.subjectDn = subjectDn
            self.additional = additional
        }
    }
}

extension Auth0Contracts1.Connections.Keys.Request.Create.SigningAlg {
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

extension Auth0Contracts1.Connections.Keys.Request.Create {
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

extension Auth0Contracts1.Connections.Keys.Reply.Create.KeyUse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encryption": .encryption
            case "signing": .signing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encryption: "encryption"
        case .signing: "signing"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Connections.Keys.Reply.Create {
    public enum KeyUse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encryption
        case signing
        case other(String)
    }
}
