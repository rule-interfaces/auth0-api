public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowMapValueParams: Hashable, Sendable, JSON.Coded {
        public var input: Auth0.FlowActionFlowMapValueParamsInput
        public var cases: JSON?
        public var fallback: Auth0.FlowActionFlowMapValueParamsFallback?

        public init(input: Auth0.FlowActionFlowMapValueParamsInput, cases: JSON? = nil, fallback: Auth0.FlowActionFlowMapValueParamsFallback? = nil) {
            self.input = input
            self.cases = cases
            self.fallback = fallback
        }
    }
}
