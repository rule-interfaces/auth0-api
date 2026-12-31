public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormStepConfig: Hashable, Sendable, JSON.Coded {
        public var components: [Auth0.FormComponent]?
        public var nextNode: Auth0.FormNodePointer?

        public init(components: [Auth0.FormComponent]? = nil, nextNode: Auth0.FormNodePointer? = nil) {
            self.components = components
            self.nextNode = nextNode
        }
    }
}
