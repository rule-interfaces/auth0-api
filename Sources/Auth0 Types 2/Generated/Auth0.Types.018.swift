public import Auth0_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateIdentityAssertionAuthorizationGrant: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAnonymousSessions: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynchronizedGroupPayload: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var directMembersCount: Int64?

        public init(id: String, name: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, directMembersCount: Int64? = nil) {
            self.id = id
            self.name = name
            self.email = email
            self.directMembersCount = directMembersCount
        }
    }
}
