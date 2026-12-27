public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject7Authentication: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject7ConnectedAccounts: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}
