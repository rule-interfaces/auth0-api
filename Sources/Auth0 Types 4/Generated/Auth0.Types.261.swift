public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordlessUserId
        public var provider: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordlessProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordlessUserId,
            provider: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.Provider,
            profileData: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordlessProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.profileData = profileData
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordlessUserId,
            provider: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.Provider,
            isSocial: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordlessProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.IsSocial {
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

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
