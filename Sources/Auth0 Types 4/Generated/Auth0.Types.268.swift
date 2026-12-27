public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustomUserId
        public let provider: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustomProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustomUserId,
            profileData: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustomProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.profileData = profileData
            self.provider = .custom
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustomUserId,
            provider: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.Provider,
            isSocial: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustomProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.Provider {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.IsSocial {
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

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
