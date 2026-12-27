public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowErrorMessageParams: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowStoreVarsParams: Hashable, Sendable, JSON.Coded {
        public var vars: JSON

        public init(vars: JSON) {
            self.vars = vars
        }
    }
}
