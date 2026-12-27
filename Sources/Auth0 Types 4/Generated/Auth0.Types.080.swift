public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetUserAuthenticationMethodResponseContent: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.SetUserAuthenticationMethodResponseContent.TypeValue
        public var id: String?
        public var name: String?
        public var totpSecret: String?
        public var phoneNumber: String?
        public var email: String?
        public var authenticationMethods: [Auth0.UserAuthenticationMethodProperties]?
        public var preferredAuthenticationMethod: Auth0.SetUserAuthenticationMethodResponseContent.PreferredAuthenticationMethod?
        public var keyId: String?
        public var publicKey: String?
        public var aaguid: String?
        public var relyingPartyIdentifier: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            type: Auth0.SetUserAuthenticationMethodResponseContent.TypeValue,
            id: String? = nil,
            name: String? = nil,
            totpSecret: String? = nil,
            phoneNumber: String? = nil,
            email: String? = nil,
            authenticationMethods: [Auth0.UserAuthenticationMethodProperties]? = nil,
            preferredAuthenticationMethod: Auth0.SetUserAuthenticationMethodResponseContent.PreferredAuthenticationMethod? = nil,
            keyId: String? = nil,
            publicKey: String? = nil,
            aaguid: String? = nil,
            relyingPartyIdentifier: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.totpSecret = totpSecret
            self.phoneNumber = phoneNumber
            self.email = email
            self.authenticationMethods = authenticationMethods
            self.preferredAuthenticationMethod = preferredAuthenticationMethod
            self.keyId = keyId
            self.publicKey = publicKey
            self.aaguid = aaguid
            self.relyingPartyIdentifier = relyingPartyIdentifier
            self.createdAt = createdAt
        }
    }
}

extension Auth0.SetUserAuthenticationMethodResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "email": .email
            case "totp": .totp
            case "webauthn-roaming": .webauthnRoaming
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
        case .other(let value): value
        }
    }
}

extension Auth0.SetUserAuthenticationMethodResponseContent.PreferredAuthenticationMethod {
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

extension Auth0.SetUserAuthenticationMethodResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case email
        case totp
        case webauthnRoaming
        case other(String)
    }
}

extension Auth0.SetUserAuthenticationMethodResponseContent {
    public enum PreferredAuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case other(String)
    }
}
