public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionDeletedPreviousObject0Authentication: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionDeletedPreviousObject0ConnectedAccounts: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var crossAppAccess: Bool?

        public init(active: Bool, crossAppAccess: Bool? = nil) {
            self.active = active
            self.crossAppAccess = crossAppAccess
        }
    }
}
