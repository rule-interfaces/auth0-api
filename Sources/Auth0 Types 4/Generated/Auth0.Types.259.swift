public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustomUserId
        public let provider: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustomProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustomUserId,
            profileData: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustomProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.profileData = profileData
            self.provider = .custom
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustomUserId,
            provider: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.Provider,
            isSocial: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustomProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.Provider {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.IsSocial {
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

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
