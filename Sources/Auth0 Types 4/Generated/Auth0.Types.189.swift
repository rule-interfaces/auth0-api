public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFlowConfig: Hashable, Sendable, JSON.Coded {
        public var flowId: String
        public var nextNode: Auth0.FormNodePointer?

        public init(flowId: String, nextNode: Auth0.FormNodePointer? = nil) {
            self.flowId = flowId
            self.nextNode = nextNode
        }
    }
}
