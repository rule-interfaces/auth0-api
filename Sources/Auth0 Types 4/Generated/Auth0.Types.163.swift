public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionEmailVerifyEmailParams: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var rules: Auth0.FlowActionEmailVerifyEmailParamsRules?

        public init(email: String, rules: Auth0.FlowActionEmailVerifyEmailParamsRules? = nil) {
            self.email = email
            self.rules = rules
        }
    }
}
