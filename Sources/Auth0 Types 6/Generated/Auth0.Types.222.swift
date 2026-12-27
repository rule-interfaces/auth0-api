public import Auth0_Types_1
public import Auth0_Types_5
public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeletedObject: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var identities: [Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItem]
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var emailVerified: Bool?
        public var username: String?
        public var phoneNumber: String?
        public var phoneVerified: Bool?
        public var appMetadata: JSON?
        public var userMetadata: JSON?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: String?
        public var nickname: String?
        public var multifactor: [String]?
        public var lastIp: String?
        public var lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var loginsCount: Int64?
        public var blocked: Bool?
        public var givenName: String?
        public var familyName: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            userId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            identities: [Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItem],
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            emailVerified: Bool? = nil,
            username: String? = nil,
            phoneNumber: String? = nil,
            phoneVerified: Bool? = nil,
            appMetadata: JSON? = nil,
            userMetadata: JSON? = nil,
            picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: String? = nil,
            nickname: String? = nil,
            multifactor: [String]? = nil,
            lastIp: String? = nil,
            lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            loginsCount: Int64? = nil,
            blocked: Bool? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.userId = userId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.identities = identities
            self.deletedAt = deletedAt
            self.email = email
            self.emailVerified = emailVerified
            self.username = username
            self.phoneNumber = phoneNumber
            self.phoneVerified = phoneVerified
            self.appMetadata = appMetadata
            self.userMetadata = userMetadata
            self.picture = picture
            self.name = name
            self.nickname = nickname
            self.multifactor = multifactor
            self.lastIp = lastIp
            self.lastLogin = lastLogin
            self.loginsCount = loginsCount
            self.blocked = blocked
            self.givenName = givenName
            self.familyName = familyName
            self.additional = additional
        }
    }
}
