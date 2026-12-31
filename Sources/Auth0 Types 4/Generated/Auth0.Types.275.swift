public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabaseUserId
        public let provider: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabaseProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabaseUserId,
            profileData: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabaseProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.profileData = profileData
            self.provider = .auth0
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabaseUserId,
            provider: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.Provider,
            isSocial: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabaseProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.Provider {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.IsSocial {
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

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auth0
    }
}

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
