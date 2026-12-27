public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabaseUserId
        public let provider: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabaseProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabaseUserId,
            profileData: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabaseProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.profileData = profileData
            self.provider = .auth0
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabaseUserId,
            provider: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.Provider,
            isSocial: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabaseProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.Provider {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.IsSocial {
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

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auth0
    }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
