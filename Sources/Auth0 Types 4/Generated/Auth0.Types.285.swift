public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterpriseUserId
        public var provider: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterpriseProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterpriseUserId,
            provider: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.Provider,
            profileData: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterpriseProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.profileData = profileData
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterpriseUserId,
            provider: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.Provider,
            isSocial: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterpriseProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ad": .ad
            case "adfs": .adfs
            case "google-apps": .googleApps
            case "ip": .ip
            case "office365": .office365
            case "oidc": .oidc
            case "okta": .okta
            case "pingfederate": .pingfederate
            case "samlp": .samlp
            case "sharepoint": .sharepoint
            case "waad": .waad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "ad"
        case .adfs: "adfs"
        case .googleApps: "google-apps"
        case .ip: "ip"
        case .office365: "office365"
        case .oidc: "oidc"
        case .okta: "okta"
        case .pingfederate: "pingfederate"
        case .samlp: "samlp"
        case .sharepoint: "sharepoint"
        case .waad: "waad"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.IsSocial {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case adfs
        case googleApps
        case ip
        case office365
        case oidc
        case okta
        case pingfederate
        case samlp
        case sharepoint
        case waad
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
