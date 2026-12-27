public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsernameAttribute: Hashable, Sendable, JSON.Coded {
        public var identifier: Auth0.UsernameAttributeIdentifier?
        public var profileRequired: Bool?
        public var signup: Auth0.SignupSchema?
        public var validation: Auth0.UsernameValidation?

        public init(identifier: Auth0.UsernameAttributeIdentifier? = nil, profileRequired: Bool? = nil, signup: Auth0.SignupSchema? = nil, validation: Auth0.UsernameValidation? = nil) {
            self.identifier = identifier
            self.profileRequired = profileRequired
            self.signup = signup
            self.validation = validation
        }
    }
}
