public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionXmlSerializeXmlParams: Hashable, Sendable, JSON.Coded {
        public var object: Auth0.FlowActionXmlSerializeXmlParamsObject

        public init(object: Auth0.FlowActionXmlSerializeXmlParamsObject) {
            self.object = object
        }
    }
}
