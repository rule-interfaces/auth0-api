public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowBooleanConditionParams: Hashable, Sendable, JSON.Coded {
        public var `if`: JSON
        public var then: [Auth0.FlowAction]?
        public var `else`: [Auth0.FlowAction]?

        public init(if: JSON, then: [Auth0.FlowAction]? = nil, else: [Auth0.FlowAction]? = nil) {
            self.`if` = `if`
            self.then = then
            self.`else` = `else`
        }
    }
}
