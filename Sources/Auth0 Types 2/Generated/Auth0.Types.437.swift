public import Auth0_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordlessProfileData: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var emailVerified: Bool?
        public var name: String?
        public var username: String?
        public var givenName: String?
        public var familyName: String?
        public var phoneNumber: String?
        public var phoneVerified: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            emailVerified: Bool? = nil,
            name: String? = nil,
            username: String? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            phoneNumber: String? = nil,
            phoneVerified: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.email = email
            self.emailVerified = emailVerified
            self.name = name
            self.username = username
            self.givenName = givenName
            self.familyName = familyName
            self.phoneNumber = phoneNumber
            self.phoneVerified = phoneVerified
            self.additional = additional
        }
    }
}
