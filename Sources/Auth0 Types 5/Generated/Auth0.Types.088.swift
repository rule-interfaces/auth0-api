public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionAttributes: Hashable, Sendable, JSON.Coded {
        public var email: Auth0.EmailAttribute?
        public var phoneNumber: Auth0.PhoneAttribute?
        public var username: Auth0.UsernameAttribute?

        public init(email: Auth0.EmailAttribute? = nil, phoneNumber: Auth0.PhoneAttribute? = nil, username: Auth0.UsernameAttribute? = nil) {
            self.email = email
            self.phoneNumber = phoneNumber
            self.username = username
        }
    }
}
