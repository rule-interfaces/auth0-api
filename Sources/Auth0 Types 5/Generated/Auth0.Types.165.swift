public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0SendEmailParams: Hashable, Sendable, JSON.Coded {
        public var to: Auth0.FlowActionAuth0SendEmailParamsTo
        public var subject: String
        public var body: String
        public var from: Auth0.FlowActionAuth0SendEmailParamsFrom?
        public var customVars: JSON?

        public init(to: Auth0.FlowActionAuth0SendEmailParamsTo, subject: String, body: String, from: Auth0.FlowActionAuth0SendEmailParamsFrom? = nil, customVars: JSON? = nil) {
            self.to = to
            self.subject = subject
            self.body = body
            self.from = from
            self.customVars = customVars
        }
    }
}
