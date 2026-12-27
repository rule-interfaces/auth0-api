public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_6
public import Coder
public import Domain
public import Form
import Form_Domain
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_Domain
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthenticationMethods: AuthenticationMethods.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts4.Users.AuthenticationMethods.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUserAuthenticationMethodsResponseContent
            func create(id: String, _ request: Auth0Contracts4.Users.AuthenticationMethods.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateUserAuthenticationMethodResponseContent
            func replace(id: String, _ request: [Auth0.SetUserAuthenticationMethods]) async throws(Auth0.Failure) -> [Auth0.SetUserAuthenticationMethodResponseContent]
            func delete(id: String) async throws(Auth0.Failure)
            func get(id: String, authenticationMethodId: String) async throws(Auth0.Failure) -> Auth0.GetUserAuthenticationMethodResponseContent
            func update(
                id: String,
                authenticationMethodId: String,
                _ request: Auth0Contracts4.Users.AuthenticationMethods.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateUserAuthenticationMethodResponseContent
            func delete(id: String, authenticationMethodId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods: HTTP.Interface {}

extension Auth0Contracts4.Users.AuthenticationMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "authentication-methods"
        HTTP.Query.form(Auth0Contracts4.Users.AuthenticationMethods.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        \.id
        "authentication-methods"
        HTTP.Body.json(Auth0Contracts4.Users.AuthenticationMethods.Request.Create.self)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/users"
        \.id
        "authentication-methods"
        HTTP.Body.json([Auth0.SetUserAuthenticationMethods].self)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.id
        "authentication-methods"
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "authentication-methods"
        \.authenticationMethodId
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/users"
        \.id
        "authentication-methods"
        \.authenticationMethodId
        HTTP.Body.json(Auth0Contracts4.Users.AuthenticationMethods.Request.Update.self)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.DeleteIdAuthenticationMethodId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.id
        "authentication-methods"
        \.authenticationMethodId
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods {
    public enum Request {}
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request {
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

extension Auth0Contracts4.Users.AuthenticationMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.TypeValue
        public var name: String?
        public var totpSecret: String?
        public var phoneNumber: String?
        public var email: String?
        public var preferredAuthenticationMethod: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.PreferredAuthenticationMethod?
        public var keyId: String?
        public var publicKey: String?
        public var aaguid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>?
        public var credentialDeviceType: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.CredentialDeviceType?
        public var credentialBackedUp: Bool?
        public var identityUserId: String?
        public var userAgent: String?
        public var userHandle: String?
        public var transports: [String]?

        public init(
            type: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.TypeValue,
            name: String? = nil,
            totpSecret: String? = nil,
            phoneNumber: String? = nil,
            email: String? = nil,
            preferredAuthenticationMethod: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.PreferredAuthenticationMethod? = nil,
            keyId: String? = nil,
            publicKey: String? = nil,
            aaguid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>? = nil,
            credentialDeviceType: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.CredentialDeviceType? = nil,
            credentialBackedUp: Bool? = nil,
            identityUserId: String? = nil,
            userAgent: String? = nil,
            userHandle: String? = nil,
            transports: [String]? = nil
        ) {
            self.type = type
            self.name = name
            self.totpSecret = totpSecret
            self.phoneNumber = phoneNumber
            self.email = email
            self.preferredAuthenticationMethod = preferredAuthenticationMethod
            self.keyId = keyId
            self.publicKey = publicKey
            self.aaguid = aaguid
            self.relyingPartyIdentifier = relyingPartyIdentifier
            self.credentialDeviceType = credentialDeviceType
            self.credentialBackedUp = credentialBackedUp
            self.identityUserId = identityUserId
            self.userAgent = userAgent
            self.userHandle = userHandle
            self.transports = transports
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var preferredAuthenticationMethod: Auth0Contracts4.Users.AuthenticationMethods.Request.Update.PreferredAuthenticationMethod?

        public init(name: String? = nil, preferredAuthenticationMethod: Auth0Contracts4.Users.AuthenticationMethods.Request.Update.PreferredAuthenticationMethod? = nil) {
            self.name = name
            self.preferredAuthenticationMethod = preferredAuthenticationMethod
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "email": .email
            case "totp": .totp
            case "webauthn-roaming": .webauthnRoaming
            case "passkey": .passkey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "phone"
        case .email: "email"
        case .totp: "totp"
        case .webauthnRoaming: "webauthn-roaming"
        case .passkey: "passkey"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Create.PreferredAuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Create.CredentialDeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "single_device": .singleDevice
            case "multi_device": .multiDevice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .singleDevice: "single_device"
        case .multiDevice: "multi_device"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case email
        case totp
        case webauthnRoaming
        case passkey
        case other(String)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Create {
    public enum PreferredAuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case other(String)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Create {
    public enum CredentialDeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case singleDevice
        case multiDevice
        case other(String)
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Update.PreferredAuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts4.Users.AuthenticationMethods.Request.Update {
    public enum PreferredAuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case other(String)
    }
}
