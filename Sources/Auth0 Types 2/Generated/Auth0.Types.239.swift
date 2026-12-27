public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0UpdateUserParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var userId: String
        public var changes: JSON

        public init(connectionId: String, userId: String, changes: JSON) {
            self.connectionId = connectionId
            self.userId = userId
            self.changes = changes
        }
    }
}
