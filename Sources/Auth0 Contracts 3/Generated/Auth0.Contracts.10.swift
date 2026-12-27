public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Encryption: Encryption.Interface, Sendable {
        public protocol Interface {
            var rekey: Auth0Contracts3.Keys.Encryption.Rekey { get }
            func list(_ query: Auth0Contracts3.Keys.Encryption.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListEncryptionKeysResponseContent
            func create(_ request: Auth0Contracts3.Keys.Encryption.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateEncryptionKeyResponseContent
            func get(kid: String) async throws(Auth0.Failure) -> Auth0.GetEncryptionKeyResponseContent
            func update(kid: String, _ request: Auth0Contracts3.Keys.Encryption.Request.Update) async throws(Auth0.Failure) -> Auth0.ImportEncryptionKeyResponseContent
            func delete(kid: String) async throws(Auth0.Failure)
            func wrappingKey(kid: String) async throws(Auth0.Failure) -> Auth0.CreateEncryptionKeyPublicWrappingResponseContent
        }
    }
}

extension Auth0Contracts3.Keys.Encryption: HTTP.Interface {}

extension Auth0Contracts3.Keys.Encryption.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/encryption"
        HTTP.Query.form(Auth0Contracts3.Keys.Encryption.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Keys.Encryption.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/keys/encryption"
        HTTP.Body.json(Auth0Contracts3.Keys.Encryption.Request.Create.self)
    }
}

extension Auth0Contracts3.Keys.Encryption.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/keys/encryption"
        \.kid
    }
}

extension Auth0Contracts3.Keys.Encryption.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v2/keys/encryption/rekey")
        "api/v2/keys/encryption"
        \.kid
        HTTP.Body.json(Auth0Contracts3.Keys.Encryption.Request.Update.self)
    }
}

extension Auth0Contracts3.Keys.Encryption.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/keys/encryption"
        \.kid
    }
}

extension Auth0Contracts3.Keys.Encryption.WrappingKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/keys/encryption"
        \.kid
        "wrapping-key"
    }
}

extension Auth0Contracts3.Keys.Encryption {
    public enum Request {}
}

extension Auth0Contracts3.Keys.Encryption.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts3.Keys.Encryption.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: Auth0Contracts3.Keys.Encryption.Request.Create.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(type: Auth0Contracts3.Keys.Encryption.Request.Create.TypeValue, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Auth0Contracts3.Keys.Encryption.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var wrappedKey: String
        @Rest
        public var additional: [String: JSON]

        public init(wrappedKey: String, additional: [String: JSON] = [:]) {
            self.wrappedKey = wrappedKey
            self.additional = additional
        }
    }
}

extension Auth0Contracts3.Keys.Encryption.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer-provided-root-key": .customerProvidedRootKey
            case "tenant-encryption-key": .tenantEncryptionKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerProvidedRootKey: "customer-provided-root-key"
        case .tenantEncryptionKey: "tenant-encryption-key"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Keys.Encryption.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerProvidedRootKey
        case tenantEncryptionKey
        case other(String)
    }
}
