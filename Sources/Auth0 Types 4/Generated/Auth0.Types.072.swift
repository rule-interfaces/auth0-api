public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerSubjectTypeAuthorization: Hashable, Sendable, JSON.Coded {
        public var user: Auth0.ResourceServerSubjectTypeAuthorizationUser?
        public var client: Auth0.ResourceServerSubjectTypeAuthorizationClient?
        public var anonymousUser: Auth0.ResourceServerSubjectTypeAuthorizationAnonymousUser?

        public init(
            user: Auth0.ResourceServerSubjectTypeAuthorizationUser? = nil,
            client: Auth0.ResourceServerSubjectTypeAuthorizationClient? = nil,
            anonymousUser: Auth0.ResourceServerSubjectTypeAuthorizationAnonymousUser? = nil
        ) {
            self.user = user
            self.client = client
            self.anonymousUser = anonymousUser
        }
    }
}
