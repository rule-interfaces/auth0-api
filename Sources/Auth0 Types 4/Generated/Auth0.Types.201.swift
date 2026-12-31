public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowReturnJsonParams: Hashable, Sendable, JSON.Coded {
        public var payload: Auth0.FlowActionFlowReturnJsonParamsPayload

        public init(payload: Auth0.FlowActionFlowReturnJsonParamsPayload) {
            self.payload = payload
        }
    }
}
