public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientMyOrganizationResponseConfiguration: Hashable, Sendable, JSON.Coded {
        public var allowedStrategies: [Auth0.ClientMyOrganizationResponseConfiguration.AllowedStrategies]
        public var connectionDeletionBehavior: Auth0.ClientMyOrganizationResponseConfiguration.ConnectionDeletionBehavior
        public var connectionProfileId: String?
        public var userAttributeProfileId: String?
        public var thirdPartyClientAccess: Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration?
        public var invitationLandingClientId: String?
        public var enforcePermissionCeiling: Bool?
        public var enforceSelfAssignmentRestriction: Bool?

        public init(
            allowedStrategies: [Auth0.ClientMyOrganizationResponseConfiguration.AllowedStrategies],
            connectionDeletionBehavior: Auth0.ClientMyOrganizationResponseConfiguration.ConnectionDeletionBehavior,
            connectionProfileId: String? = nil,
            userAttributeProfileId: String? = nil,
            thirdPartyClientAccess: Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration? = nil,
            invitationLandingClientId: String? = nil,
            enforcePermissionCeiling: Bool? = nil,
            enforceSelfAssignmentRestriction: Bool? = nil
        ) {
            self.allowedStrategies = allowedStrategies
            self.connectionDeletionBehavior = connectionDeletionBehavior
            self.connectionProfileId = connectionProfileId
            self.userAttributeProfileId = userAttributeProfileId
            self.thirdPartyClientAccess = thirdPartyClientAccess
            self.invitationLandingClientId = invitationLandingClientId
            self.enforcePermissionCeiling = enforcePermissionCeiling
            self.enforceSelfAssignmentRestriction = enforceSelfAssignmentRestriction
        }
    }
}

extension Auth0.ClientMyOrganizationResponseConfiguration.AllowedStrategies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pingfederate": .pingfederate
            case "adfs": .adfs
            case "waad": .waad
            case "google-apps": .googleApps
            case "okta": .okta
            case "oidc": .oidc
            case "samlp": .samlp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pingfederate: "pingfederate"
        case .adfs: "adfs"
        case .waad: "waad"
        case .googleApps: "google-apps"
        case .okta: "okta"
        case .oidc: "oidc"
        case .samlp: "samlp"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientMyOrganizationResponseConfiguration.ConnectionDeletionBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "allow_if_empty": .allowIfEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .allowIfEmpty: "allow_if_empty"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientMyOrganizationResponseConfiguration {
    public enum AllowedStrategies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pingfederate
        case adfs
        case waad
        case googleApps
        case okta
        case oidc
        case samlp
        case other(String)
    }
}

extension Auth0.ClientMyOrganizationResponseConfiguration {
    public enum ConnectionDeletionBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case allowIfEmpty
        case other(String)
    }
}
