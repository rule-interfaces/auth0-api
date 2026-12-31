public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionJsonSerializeJsonParams: Hashable, Sendable, JSON.Coded {
        public var object: Auth0.FlowActionJsonSerializeJsonParamsObject

        public init(object: Auth0.FlowActionJsonSerializeJsonParamsObject) {
            self.object = object
        }
    }
}
