public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0SendEmailParamsFrom: Hashable, Sendable, JSON.Coded {
        public var email: Auth0.FlowActionAuth0SendEmailParamsFromEmail
        public var name: String?

        public init(email: Auth0.FlowActionAuth0SendEmailParamsFromEmail, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
