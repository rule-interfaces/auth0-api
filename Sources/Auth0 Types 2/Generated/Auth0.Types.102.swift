public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersEnrollment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Auth0.UsersEnrollment.Status?
        public var type: String?
        public var name: String?
        public var identifier: String?
        public var phoneNumber: String?
        public var authMethod: Auth0.UsersEnrollment.AuthMethod?
        public var enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastAuth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            status: Auth0.UsersEnrollment.Status? = nil,
            type: String? = nil,
            name: String? = nil,
            identifier: String? = nil,
            phoneNumber: String? = nil,
            authMethod: Auth0.UsersEnrollment.AuthMethod? = nil,
            enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastAuth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.status = status
            self.type = type
            self.name = name
            self.identifier = identifier
            self.phoneNumber = phoneNumber
            self.authMethod = authMethod
            self.enrolledAt = enrolledAt
            self.lastAuth = lastAuth
            self.additional = additional
        }
    }
}

extension Auth0.UsersEnrollment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "confirmed": .confirmed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .confirmed: "confirmed"
        case .other(let value): value
        }
    }
}

extension Auth0.UsersEnrollment.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticator": .authenticator
            case "guardian": .guardian
            case "sms": .sms
            case "webauthn-platform": .webauthnPlatform
            case "webauthn-roaming": .webauthnRoaming
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticator: "authenticator"
        case .guardian: "guardian"
        case .sms: "sms"
        case .webauthnPlatform: "webauthn-platform"
        case .webauthnRoaming: "webauthn-roaming"
        case .other(let value): value
        }
    }
}

extension Auth0.UsersEnrollment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case confirmed
        case other(String)
    }
}

extension Auth0.UsersEnrollment {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticator
        case guardian
        case sms
        case webauthnPlatform
        case webauthnRoaming
        case other(String)
    }
}
