public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientOIDCBackchannelLogoutInitiators: Hashable, Sendable, JSON.Coded {
        public var mode: Auth0.ClientOIDCBackchannelLogoutInitiators.Mode?
        public var selectedInitiators: [Auth0.ClientOIDCBackchannelLogoutInitiators.SelectedInitiators]?
        @Rest
        public var additional: [String: JSON]

        public init(
            mode: Auth0.ClientOIDCBackchannelLogoutInitiators.Mode? = nil,
            selectedInitiators: [Auth0.ClientOIDCBackchannelLogoutInitiators.SelectedInitiators]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.mode = mode
            self.selectedInitiators = selectedInitiators
            self.additional = additional
        }
    }
}

extension Auth0.ClientOIDCBackchannelLogoutInitiators.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientOIDCBackchannelLogoutInitiators.SelectedInitiators {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rp-logout": .rpLogout
            case "idp-logout": .idpLogout
            case "password-changed": .passwordChanged
            case "session-expired": .sessionExpired
            case "session-revoked": .sessionRevoked
            case "account-deleted": .accountDeleted
            case "email-identifier-changed": .emailIdentifierChanged
            case "mfa-phone-unenrolled": .mfaPhoneUnenrolled
            case "account-deactivated": .accountDeactivated
            case "profile-changed": .profileChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rpLogout: "rp-logout"
        case .idpLogout: "idp-logout"
        case .passwordChanged: "password-changed"
        case .sessionExpired: "session-expired"
        case .sessionRevoked: "session-revoked"
        case .accountDeleted: "account-deleted"
        case .emailIdentifierChanged: "email-identifier-changed"
        case .mfaPhoneUnenrolled: "mfa-phone-unenrolled"
        case .accountDeactivated: "account-deactivated"
        case .profileChanged: "profile-changed"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientOIDCBackchannelLogoutInitiators {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case all
        case other(String)
    }
}

extension Auth0.ClientOIDCBackchannelLogoutInitiators {
    public enum SelectedInitiators: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rpLogout
        case idpLogout
        case passwordChanged
        case sessionExpired
        case sessionRevoked
        case accountDeleted
        case emailIdentifierChanged
        case mfaPhoneUnenrolled
        case accountDeactivated
        case profileChanged
        case other(String)
    }
}
