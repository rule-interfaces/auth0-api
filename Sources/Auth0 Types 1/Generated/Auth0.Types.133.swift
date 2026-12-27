public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamActionConfiguration: Hashable, Sendable, JSON.Coded {
        public var actionId: String

        public init(actionId: String) {
            self.actionId = actionId
        }
    }
}
