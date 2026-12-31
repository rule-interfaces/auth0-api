public import Auth0_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationInviter: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationInvitee: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(email: Coder::Coder.Text<Email::Email.Address>) {
            self.email = email
        }
    }
}
