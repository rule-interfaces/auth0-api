public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneAttribute: Hashable, Sendable, JSON.Coded {
        public var identifier: Auth0.PhoneAttributeIdentifier?
        public var profileRequired: Bool?
        public var signup: Auth0.SignupVerified?

        public init(identifier: Auth0.PhoneAttributeIdentifier? = nil, profileRequired: Bool? = nil, signup: Auth0.SignupVerified? = nil) {
            self.identifier = identifier
            self.profileRequired = profileRequired
            self.signup = signup
        }
    }
}
