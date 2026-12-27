public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustomUserId
        public let provider: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustomProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustomUserId,
            profileData: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustomProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.profileData = profileData
            self.provider = .custom
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustomUserId,
            provider: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.Provider,
            isSocial: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustomProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.Provider {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.IsSocial {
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

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
