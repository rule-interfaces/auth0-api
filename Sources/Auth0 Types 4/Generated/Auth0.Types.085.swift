public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserIdentity: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.UserId
        public var provider: String
        @Named("profileData")
        public var profileData: Auth0.UserProfileData?
        @Named("isSocial")
        public var isSocial: Bool?
        public var accessToken: String?
        public var accessTokenSecret: String?
        public var refreshToken: String?

        public init(
            connection: String,
            userId: Auth0.UserId,
            provider: String,
            profileData: Auth0.UserProfileData? = nil,
            isSocial: Bool? = nil,
            accessToken: String? = nil,
            accessTokenSecret: String? = nil,
            refreshToken: String? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.profileData = profileData
            self.isSocial = isSocial
            self.accessToken = accessToken
            self.accessTokenSecret = accessTokenSecret
            self.refreshToken = refreshToken
        }
    }
}
