public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileData: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var emailVerified: Bool?
        public var name: String?
        public var username: String?
        public var givenName: String?
        public var phoneNumber: String?
        public var phoneVerified: Bool?
        public var familyName: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            email: String? = nil,
            emailVerified: Bool? = nil,
            name: String? = nil,
            username: String? = nil,
            givenName: String? = nil,
            phoneNumber: String? = nil,
            phoneVerified: Bool? = nil,
            familyName: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.email = email
            self.emailVerified = emailVerified
            self.name = name
            self.username = username
            self.givenName = givenName
            self.phoneNumber = phoneNumber
            self.phoneVerified = phoneVerified
            self.familyName = familyName
            self.additional = additional
        }
    }
}
