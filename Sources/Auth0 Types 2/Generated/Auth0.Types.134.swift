public import Auth0_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupBigqueryOauthJwt: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var projectId: String?
        public var privateKey: String?
        public var clientEmail: Coder::Coder.Text<Email::Email.Address>?

        public init(type: String? = nil, projectId: String? = nil, privateKey: String? = nil, clientEmail: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.type = type
            self.projectId = projectId
            self.privateKey = privateKey
            self.clientEmail = clientEmail
        }
    }
}
