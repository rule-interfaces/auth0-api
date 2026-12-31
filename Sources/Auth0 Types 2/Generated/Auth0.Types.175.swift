public import Auth0_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleMember: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var picture: String?
        public var name: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(userId: String? = nil, picture: String? = nil, name: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.userId = userId
            self.picture = picture
            self.name = name
            self.email = email
        }
    }
}
