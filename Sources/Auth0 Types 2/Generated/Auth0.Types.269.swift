public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsernameAllowedTypes: Hashable, Sendable, JSON.Coded {
        public var email: Bool?
        public var phoneNumber: Bool?

        public init(email: Bool? = nil, phoneNumber: Bool? = nil) {
            self.email = email
            self.phoneNumber = phoneNumber
        }
    }
}
