public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessUserId
        public var provider: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessUserId,
            provider: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.Provider,
            profileData: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.profileData = profileData
            self.isSocial = .`false`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessUserId,
            provider: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.Provider,
            isSocial: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.Provider {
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

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.IsSocial {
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

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
