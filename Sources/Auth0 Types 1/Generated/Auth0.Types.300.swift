public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionDeletedPreviousObject7OptionsFederatedConnectionsAccessTokens: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}
