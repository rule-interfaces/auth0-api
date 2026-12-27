public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0MakeCallParams: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var message: String
        public var from: String?
        public var customVars: JSON?

        public init(to: String, message: String, from: String? = nil, customVars: JSON? = nil) {
            self.to = to
            self.message = message
            self.from = from
            self.customVars = customVars
        }
    }
}
