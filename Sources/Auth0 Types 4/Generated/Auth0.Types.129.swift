public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMember: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var picture: String?
        public var name: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var roles: [Auth0.OrganizationMemberRole]?

        public init(userId: String? = nil, picture: String? = nil, name: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, roles: [Auth0.OrganizationMemberRole]? = nil) {
            self.userId = userId
            self.picture = picture
            self.name = name
            self.email = email
            self.roles = roles
        }
    }
}
