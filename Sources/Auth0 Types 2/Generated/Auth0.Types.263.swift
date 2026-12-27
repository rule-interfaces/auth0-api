public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionTwilioMakeCallParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var from: String
        public var to: String
        public var payload: String

        public init(connectionId: String, from: String, to: String, payload: String) {
            self.connectionId = connectionId
            self.from = from
            self.to = to
            self.payload = payload
        }
    }
}
