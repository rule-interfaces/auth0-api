public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0CreateUserParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var payload: JSON

        public init(connectionId: String, payload: JSON) {
            self.connectionId = connectionId
            self.payload = payload
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0GetUserParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var userId: String

        public init(connectionId: String, userId: String) {
            self.connectionId = connectionId
            self.userId = userId
        }
    }
}
