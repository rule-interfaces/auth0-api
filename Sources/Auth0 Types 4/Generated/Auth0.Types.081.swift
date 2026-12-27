public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserAuthenticationMethodResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Auth0.GetUserAuthenticationMethodResponseContent.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var confirmed: Bool?
        public var name: String?
        public var authenticationMethods: [Auth0.UserAuthenticationMethodProperties]?
        public var preferredAuthenticationMethod: Auth0.GetUserAuthenticationMethodResponseContent.PreferredAuthenticationMethod?
        public var linkId: String?
        public var phoneNumber: String?
        public var email: String?
        public var keyId: String?
        public var publicKey: String?
        public var enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastAuthAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentialDeviceType: String?
        public var credentialBackedUp: Bool?
        public var identityUserId: String?
        public var userAgent: String?
        public var userHandle: String?
        public var transports: [String]?
        public var aaguid: String?
        public var relyingPartyIdentifier: String?

        public init(
            id: String,
            type: Auth0.GetUserAuthenticationMethodResponseContent.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            confirmed: Bool? = nil,
            name: String? = nil,
            authenticationMethods: [Auth0.UserAuthenticationMethodProperties]? = nil,
            preferredAuthenticationMethod: Auth0.GetUserAuthenticationMethodResponseContent.PreferredAuthenticationMethod? = nil,
            linkId: String? = nil,
            phoneNumber: String? = nil,
            email: String? = nil,
            keyId: String? = nil,
            publicKey: String? = nil,
            enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastAuthAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentialDeviceType: String? = nil,
            credentialBackedUp: Bool? = nil,
            identityUserId: String? = nil,
            userAgent: String? = nil,
            userHandle: String? = nil,
            transports: [String]? = nil,
            aaguid: String? = nil,
            relyingPartyIdentifier: String? = nil
        ) {
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.confirmed = confirmed
            self.name = name
            self.authenticationMethods = authenticationMethods
            self.preferredAuthenticationMethod = preferredAuthenticationMethod
            self.linkId = linkId
            self.phoneNumber = phoneNumber
            self.email = email
            self.keyId = keyId
            self.publicKey = publicKey
            self.enrolledAt = enrolledAt
            self.lastAuthAt = lastAuthAt
            self.credentialDeviceType = credentialDeviceType
            self.credentialBackedUp = credentialBackedUp
            self.identityUserId = identityUserId
            self.userAgent = userAgent
            self.userHandle = userHandle
            self.transports = transports
            self.aaguid = aaguid
            self.relyingPartyIdentifier = relyingPartyIdentifier
        }
    }
}

extension Auth0.GetUserAuthenticationMethodResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "recovery-code": .recoveryCode
            case "totp": .totp
            case "push": .push
            case "phone": .phone
            case "email": .email
            case "email-verification": .emailVerification
            case "webauthn-roaming": .webauthnRoaming
            case "webauthn-platform": .webauthnPlatform
            case "guardian": .guardian
            case "passkey": .passkey
            case "password": .password
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recoveryCode: "recovery-code"
        case .totp: "totp"
        case .push: "push"
        case .phone: "phone"
        case .email: "email"
        case .emailVerification: "email-verification"
        case .webauthnRoaming: "webauthn-roaming"
        case .webauthnPlatform: "webauthn-platform"
        case .guardian: "guardian"
        case .passkey: "passkey"
        case .password: "password"
        case .other(let value): value
        }
    }
}

extension Auth0.GetUserAuthenticationMethodResponseContent.PreferredAuthenticationMethod {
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

extension Auth0.GetUserAuthenticationMethodResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recoveryCode
        case totp
        case push
        case phone
        case email
        case emailVerification
        case webauthnRoaming
        case webauthnPlatform
        case guardian
        case passkey
        case password
        case other(String)
    }
}

extension Auth0.GetUserAuthenticationMethodResponseContent {
    public enum PreferredAuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case other(String)
    }
}
