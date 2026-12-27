public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormRouterRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var condition: JSON
        public var alias: String?
        public var nextNode: Auth0.FormNodePointer?

        public init(id: String, condition: JSON, alias: String? = nil, nextNode: Auth0.FormNodePointer? = nil) {
            self.id = id
            self.condition = condition
            self.alias = alias
            self.nextNode = nextNode
        }
    }
}
